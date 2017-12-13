From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] atk: clean up
Date: Wed, 13 Dec 2017 11:38:11 +0000
Message-ID: <32626.c351366510@nixpkgs.nixlore.dev>
In-Reply-To: <32626@nixpkgs.nixlore.dev>
References: <32626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32626#issuecomment-351366510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mikutter fails to build:

Build log
```
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/84mhf8b2qfmqlvq2ahj9acjpjmr9mkkj-ruby2.3.5-gio2-3.1.9/lib/ruby/gems/2.3.0/bin
  Gem home: /nix/store/84mhf8b2qfmqlvq2ahj9acjpjmr9mkkj-ruby2.3.5-gio2-3.1.9/lib/ruby/gems/2.3.0
Building native extensions.  This could take a while...
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/rlbz8x089s4yrgfrfw60nxwcnb7g33sd-ruby2.3.5-pango-3.1.9/lib/ruby/gems/2.3.0/bin
  Gem home: /nix/store/rlbz8x089s4yrgfrfw60nxwcnb7g33sd-ruby2.3.5-pango-3.1.9/lib/ruby/gems/2.3.0
Building native extensions.  This could take a while...
ERROR:  Error installing /nix/store/h3zk0ldid1acka8wd5abxxa3ppi24pys-gio2-3.1.9.gem:
	ERROR: Failed to build gem native extension.

    current directory: /nix/store/84mhf8b2qfmqlvq2ahj9acjpjmr9mkkj-ruby2.3.5-gio2-3.1.9/lib/ruby/gems/2.3.0/gems/gio2-3.1.9/ext/gio2
/nix/store/fh53an3sv5ra1kb9vp10fy01xjjfx00l-ruby-2.3.5/bin/ruby -r ./siteconf20171213-1104-1hqvzbo.rb extconf.rb
checking for --enable-debug-build option... no
checking for -Wall option to compiler... yes
checking for -Waggregate-return option to compiler... yes
checking for -Wcast-align option to compiler... yes
checking for -Wextra option to compiler... yes
checking for -Wformat=2 option to compiler... yes
checking for -Winit-self option to compiler... yes
checking for -Wlarger-than-65500 option to compiler... yes
checking for -Wmissing-declarations option to compiler... yes
checking for -Wmissing-format-attribute option to compiler... yes
checking for -Wmissing-include-dirs option to compiler... yes
checking for -Wmissing-noreturn option to compiler... yes
checking for -Wmissing-prototypes option to compiler... yes
checking for -Wnested-externs option to compiler... yes
checking for -Wold-style-definition option to compiler... yes
checking for -Wpacked option to compiler... yes
checking for -Wp,-D_FORTIFY_SOURCE=2 option to compiler... yes
checking for -Wpointer-arith option to compiler... yes
checking for -Wswitch-default option to compiler... yes
checking for -Wswitch-enum option to compiler... yes
checking for -Wundef option to compiler... yes
checking for -Wout-of-line-declaration option to compiler... no
checking for -Wunsafe-loop-optimizations option to compiler... yes
checking for -Wwrite-strings option to compiler... yes
checking for Windows... no
checking for gio-2.0... yes
checking for gobject-introspection-1.0... no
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
	--ruby=/nix/store/fh53an3sv5ra1kb9vp10fy01xjjfx00l-ruby-2.3.5/bin/$(RUBY_BASE_NAME)
	--enable-debug-build
	--disable-debug-build
	--with-pkg-config
	--without-pkg-config
	--with-override-variables
	--without-override-variables

To see why this extension failed to compile, please check the mkmf.log which can be found here:

  /nix/store/84mhf8b2qfmqlvq2ahj9acjpjmr9mkkj-ruby2.3.5-gio2-3.1.9/lib/ruby/gems/2.3.0/extensions/x86_64-linux/2.3.0/gio2-3.1.9/mkmf.log

extconf failed, exit code 1

Gem files will remain installed in /nix/store/84mhf8b2qfmqlvq2ahj9acjpjmr9mkkj-ruby2.3.5-gio2-3.1.9/lib/ruby/gems/2.3.0/gems/gio2-3.1.9 for inspection.
Results logged to /nix/store/84mhf8b2qfmqlvq2ahj9acjpjmr9mkkj-ruby2.3.5-gio2-3.1.9/lib/ruby/gems/2.3.0/extensions/x86_64-linux/2.3.0/gio2-3.1.9/gem_make.out
builder for ‘/nix/store/633imb0w5kc82ls5rvrvvnbz6fwnzpsl-ruby2.3.5-gio2-3.1.9.drv’ failed with exit code 1
```
Adding `gobjectIntrospection` to `buildInputs` is not enough.
