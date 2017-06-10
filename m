From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vagrant_libvirt: init at 1.9.5
Date: Sat, 10 Jun 2017 14:17:00 +0000
Message-ID: <26202.c307567808@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202#issuecomment-307567808
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've modified the package,so the wrapper now provides the installed dependent gems to vagrant, while the build succeeds now. However, when running vagrant, it complains about `vagrant` not being found.

> \# /nix/store/czcw4vy3njyqa0aqvydn0rgw1dkhz41d-vagrant-1.9.5/bin/vagrant                                                                         ~/nixpkgs
> /nix/store/bgblhgkpb4aygvym0aa450yniacy12jk-ruby-2.3.3/lib/ruby/site_ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- vagrant (LoadError)
>         from /nix/store/bgblhgkpb4aygvym0aa450yniacy12jk-ruby-2.3.3/lib/ruby/site_ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
>         from /nix/store/czcw4vy3njyqa0aqvydn0rgw1dkhz41d-vagrant-1.9.5/bin/.vagrant-wrapped:62:in '\<main>'

The error comes from `/nix/store/czcw4vy3njyqa0aqvydn0rgw1dkhz41d-vagrant-1.9.5/bin/.vagrant-wrapped`, which includes the following lines. The script can find `log4r`, but cannot find `vagrant` and it fails there.

>   require 'log4r'
>   require 'vagrant'
>   require 'vagrant/bundler'
>   require 'vagrant/cli'
>   require 'vagrant/util/platform'

@zimbatm, building from source is a lot nicer than using the package that has already been build. Hopefully, we can merge the new version of vagrant (once working), which builds from source, and remove the old version from nixpkgs.

@zimbatm @Mic92 Any ideas how to resolve the final issue, so we can finally make this work and possibly merge into nixpkgs.
