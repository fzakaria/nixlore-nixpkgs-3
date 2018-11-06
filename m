From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rack: 1.6.* -> 1.6.11, 2.0.* -> 2.0.6 (CVE-2018-16470, CVE-2018-16471)
Date: Tue, 06 Nov 2018 11:36:57 +0000
Message-ID: <49817.c436223197@nixpkgs.nixlore.dev>
In-Reply-To: <49817@nixpkgs.nixlore.dev>
References: <49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49817#issuecomment-436223197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only metasploit seems to fail. `export HOME=$TEMPDIR` could fix this:
```
$ nix-shell -p metasploit
these derivations will be built:
  /nix/store/snz162malyad7vb7xym1bwfn8qlq6ww0-ruby2.5.3-metasploit-framework-4.16.1.drv
  /nix/store/90s2ykkfc7xyzfmndjs22s498yhg59wg-metasploit-bundler-env.drv
  /nix/store/prkcynr3qmmcbhxidkrh5k7spjgd86bz-metasploit-framework-4.16.1.drv
building '/nix/store/snz162malyad7vb7xym1bwfn8qlq6ww0-ruby2.5.3-metasploit-framework-4.16.1.drv'...
unpacking sources
unpacking source archive /nix/store/mn33xvzbs9m56h0pn1x7iq4cig6p53f7-metasploit-framework-dbec1c2
source root is metasploit-framework-dbec1c2
patching sources
configuring
fixing libtool script ./external/source/vncdll/winvnc/libjpeg/ltmain.sh
no configure script, doing nothing
building
installing
buildFlags:
/nix/store/r2vsi140pys7jnzyk0qz1fj9aji6sq40-ruby2.5.3-rb-readline-0.5.5/lib/ruby/gems/2.5.0/gems/rb-readline-0.5.5/lib/rbreadline.rb:1097:in `<module:RbReadline>': HOME environment variable (or HOMEDRIVE and HOMEPATH) must be set and point to a directory (RuntimeError)
        from /nix/store/r2vsi140pys7jnzyk0qz1fj9aji6sq40-ruby2.5.3-rb-readline-0.5.5/lib/ruby/gems/2.5.0/gems/rb-readline-0.5.5/lib/rbreadline.rb:17:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/r2vsi140pys7jnzyk0qz1fj9aji6sq40-ruby2.5.3-rb-readline-0.5.5/lib/ruby/gems/2.5.0/gems/rb-readline-0.5.5/lib/readline.rb:10:in `<module:Readline>'
        from /nix/store/r2vsi140pys7jnzyk0qz1fj9aji6sq40-ruby2.5.3-rb-readline-0.5.5/lib/ruby/gems/2.5.0/gems/rb-readline-0.5.5/lib/readline.rb:8:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/2s7rza6v04r2zwifxb6r5n47kqw7hig4-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendor/thor/lib/thor/line_editor/readline.rb:2:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/2s7rza6v04r2zwifxb6r5n47kqw7hig4-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendor/thor/lib/thor/line_editor.rb:2:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/2s7rza6v04r2zwifxb6r5n47kqw7hig4-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendor/thor/lib/thor/base.rb:8:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/2s7rza6v04r2zwifxb6r5n47kqw7hig4-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendor/thor/lib/thor.rb:2:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/2s7rza6v04r2zwifxb6r5n47kqw7hig4-bundler-1.16.4/lib/ruby/gems/2.5.0/gems/bundler-1.16.4/lib/bundler/vendored_thor.rb:8:in `<top (required)>'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/imzyjwl9yv28h02zwsjpdsb2va7s8rqk-ruby-2.5.3/lib/ruby/site_ruby/2.5.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from /nix/store/6g99037s460cbv2drh4l7hrny09lc19q-nix-bundle-install.rb:2:in `<main>'
builder for '/nix/store/snz162malyad7vb7xym1bwfn8qlq6ww0-ruby2.5.3-metasploit-framework-4.16.1.drv' failed with exit code 1
cannot build derivation '/nix/store/90s2ykkfc7xyzfmndjs22s498yhg59wg-metasploit-bundler-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/prkcynr3qmmcbhxidkrh5k7spjgd86bz-metasploit-framework-4.16.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/prkcynr3qmmcbhxidkrh5k7spjgd86bz-metasploit-framework-4.16.1.drv' failed
```
