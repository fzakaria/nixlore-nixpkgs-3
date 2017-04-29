From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jekyll package broken, also wont build from ruby gems
Date: Sat, 29 Apr 2017 00:13:12 +0000
Message-ID: <25282.c298133407@nixpkgs.nixlore.dev>
In-Reply-To: <25282@nixpkgs.nixlore.dev>
References: <25282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25282#issuecomment-298133407
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Well I tried setting up a brand new jekyll site and it **did** work.

---

I think maybe the problem is that I'm using the github-pages gem. I tried building though and ran into another Ruby error:
```
gem install github-pages                        john@atom
Building native extensions.  This could take a while...
ERROR:  Error installing github-pages:
        ERROR: Failed to build gem native extension.

    current directory: /home/john/.gem/ruby/2.3.0/gems/ffi-1.9.18/ext/ffi_c
/nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/bin/ruby -r ./siteconf20170428-27606-1rb9kgl.rb extconf.rb
checking for ffi.h... *** extconf.rb failed ***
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
        --ruby=/nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/bin/$(RUBY_BASE_NAME)
        --with-ffi_c-dir
        --without-ffi_c-dir
        --with-ffi_c-include
        --without-ffi_c-include=${ffi_c-dir}/include
        --with-ffi_c-lib
        --without-ffi_c-lib=${ffi_c-dir}/lib
        --with-libffi-config
        --without-libffi-config
        --with-pkg-config
        --without-pkg-config
/nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:456:in `try_do': The compiler failed to generate an executable file. (RuntimeError)
You have to install development tools first.
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:587:in `try_cpp'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:1091:in `block in have_header'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:942:in `block in checking_for'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:350:in `block (2 levels) in postpone'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:320:in `open'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:350:in `block in postpone'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:320:in `open'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:346:in `postpone'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:941:in `checking_for'
        from /nix/store/nmwczzzdhk1lzi1ldxr0ivy13yrm1a5h-ruby-2.3.3/lib/ruby/2.3.0/mkmf.rb:1090:in `have_header'
        from extconf.rb:16:in `<main>'

To see why this extension failed to compile, please check the mkmf.log which can be found here:

  /home/john/.gem/ruby/2.3.0/extensions/x86_64-linux/2.3.0/ffi-1.9.18/mkmf.log

extconf failed, exit code 1

Gem files will remain installed in /home/john/.gem/ruby/2.3.0/gems/ffi-1.9.18 for inspection.
Results logged to /home/john/.gem/ruby/2.3.0/extensions/x86_64-linux/2.3.0/ffi-1.9.18/gem_make.out

```
