From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Sat, 15 Dec 2018 11:08:44 +0000
Message-ID: <49220.c447560511@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-447560511
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this work? I tried running `vagrant plugin install vagrant-libvirt`, but I just got
```
Installing the 'vagrant-libvirt' plugin. This can take a few minutes...
Fetching: excon-0.62.0.gem (100%)
Fetching: formatador-0.2.5.gem (100%)
Fetching: fog-core-1.43.0.gem (100%)
Fetching: fog-json-1.2.0.gem (100%)
Fetching: mini_portile2-2.3.0.gem (100%)
Fetching: fog-xml-0.1.3.gem (100%)
Fetching: ruby-libvirt-0.7.1.gem (100%)
Building native extensions. This could take a while...
Bundler, the underlying system Vagrant uses to install plugins,
reported an error. The error is shown below. These errors are usually
caused by misconfigured plugin installations or transient network
issues. The error from Bundler is:

ERROR: Failed to build gem native extension.

    current directory: /home/matthew/.vagrant.d/gems/2.5.3/gems/ruby-libvirt-0.7.1/ext/libvirt
/nix/store/8wg1if3a1krbwwi85cvkv8xagcrzdsrb-ruby-2.5.3/bin/ruby -r ./siteconf20181215-20807-bw4rki.rb extconf.rb
*** extconf.rb failed ***
Could not create Makefile due to some reason, probably lack of necessary
libraries and/or headers.  Check the mkmf.log file for more details.  You may
need configuration options.

Provided configuration options:
	--with-opt-dir
	--without-opt-dir
	--with-opt-include
	--without-opt-include=${opt-dir}/include
	--with-opt-lib
	--without-opt-lib=${opt-dir}/lib
	--with-make-prog
	--without-make-prog
	--srcdir=.
	--curdir
	--ruby=/nix/store/8wg1if3a1krbwwi85cvkv8xagcrzdsrb-ruby-2.5.3/bin/$(RUBY_BASE_NAME)
	--with-libvirt-include
	--without-libvirt-include
	--with-libvirt-lib
	--without-libvirt-lib
	--with-libvirt-config
	--without-libvirt-config
	--with-pkg-config
	--without-pkg-config
/nix/store/8wg1if3a1krbwwi85cvkv8xagcrzdsrb-ruby-2.5.3/lib/ruby/2.5.0/mkmf.rb:456:in `try_do': The compiler failed to generate an executable file. (RuntimeError)
You have to install development tools first.
	from /nix/store/8wg1if3a1krbwwi85cvkv8xagcrzdsrb-ruby-2.5.3/lib/ruby/2.5.0/mkmf.rb:541:in `try_link0'
	from /nix/store/8wg1if3a1krbwwi85cvkv8xagcrzdsrb-ruby-2.5.3/lib/ruby/2.5.0/mkmf.rb:559:in `try_link'
	from /nix/store/8wg1if3a1krbwwi85cvkv8xagcrzdsrb-ruby-2.5.3/lib/ruby/2.5.0/mkmf.rb:661:in `try_ldflags'
	from /nix/store/8wg1if3a1krbwwi85cvkv8xagcrzdsrb-ruby-2.5.3/lib/ruby/2.5.0/mkmf.rb:1821:in `pkg_config'
	from extconf.rb:72:in `<main>'

To see why this extension failed to compile, please check the mkmf.log which can be found here:

  /home/matthew/.vagrant.d/gems/2.5.3/extensions/x86_64-linux/2.5.0/ruby-libvirt-0.7.1/mkmf.log

extconf failed, exit code 1

Gem files will remain installed in /home/matthew/.vagrant.d/gems/2.5.3/gems/ruby-libvirt-0.7.1 for inspection.
Results logged to /home/matthew/.vagrant.d/gems/2.5.3/extensions/x86_64-linux/2.5.0/ruby-libvirt-0.7.1/gem_make.out
```
