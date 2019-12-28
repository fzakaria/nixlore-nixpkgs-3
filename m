From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages: update
Date: Sat, 28 Dec 2019 12:22:04 +0000
Message-ID: <76595.c569412397@nixpkgs.nixlore.dev>
In-Reply-To: <76595@nixpkgs.nixlore.dev>
References: <76595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76595#issuecomment-569412397
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A rubyPackages.libv8
warning: unknown setting 'experimental-features'
these derivations will be built:
  /nix/store/sp1avshcxayp723xaqfcgahwhxqc59wb-ruby2.6.5-libv8-7.3.492.27.1.drv
building '/nix/store/sp1avshcxayp723xaqfcgahwhxqc59wb-ruby2.6.5-libv8-7.3.492.27.1.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
buildFlags: --with-system-v8=true
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/bin
  Gem home: /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0
Building native extensions with: '--with-system-v8=true'
This could take a while...
ERROR:  Error installing /nix/store/n6j9aksqr2bb6vsd2aiv3i9i2q3v1ady-libv8-7.3.492.27.1.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/gems/libv8-7.3.492.27.1/ext/libv8
/nix/store/7l24siwk9yw0znjpcapq0rvpdghxmwsc-ruby-2.6.5/bin/ruby -I /nix/store/7l24siwk9yw0znjpcapq0rvpdghxmwsc-ruby-2.6.5/lib/ruby/2.6.0 -r ./siteconf20191228-8-101f4fp.rb extconf.rb --with-system-v8\=true
creating Makefile
/nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/gems/libv8-7.3.492.27.1/ext/libv8/builder.rb:83:in `block in setup_build_deps!': unable to fetch v8 source (RuntimeError)
        from /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/gems/libv8-7.3.492.27.1/ext/libv8/builder.rb:81:in `chdir'
        from /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/gems/libv8-7.3.492.27.1/ext/libv8/builder.rb:81:in `setup_build_deps!'
        from /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/gems/libv8-7.3.492.27.1/ext/libv8/builder.rb:40:in `build_libv8!'
        from /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/gems/libv8-7.3.492.27.1/ext/libv8/location.rb:24:in `install!'
        from extconf.rb:7:in `<main>'

extconf failed, exit code 1

Gem files will remain installed in /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/gems/libv8-7.3.492.27.1 for inspection.
Results logged to /nix/store/31nix2zsgnnrqn5sckfcyph4rb3nkvhy-ruby2.6.5-libv8-7.3.492.27.1/lib/ruby/gems/2.6.0/extensions/x86_64-linux/2.6.0/libv8-7.3.492.27.1/gem_make.out
builder for '/nix/store/sp1avshcxayp723xaqfcgahwhxqc59wb-ruby2.6.5-libv8-7.3.492.27.1.drv' failed with exit code 1
error: build of '/nix/store/sp1avshcxayp723xaqfcgahwhxqc59wb-ruby2.6.5-libv8-7.3.492.27.1.drv' failed
```
> unable to fetch v8 source (RuntimeError)

looks like they are ignoring the --with-system-v8=true option now: https://github.com/rubyjs/libv8/commit/c714ddf12c4c16f5a66814f12e1ecc81d9c3cf3a#diff-e4644139217623558c4f0b5fd4e07805

since version v6.7.288.46.0
