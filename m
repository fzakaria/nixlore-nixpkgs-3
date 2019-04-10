From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluentd: 1.2.3 -> 1.4.2
Date: Wed, 10 Apr 2019 08:29:45 +0000
Message-ID: <59234.c481592950@nixpkgs.nixlore.dev>
In-Reply-To: <59234@nixpkgs.nixlore.dev>
References: <59234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59234#issuecomment-481592950
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the `thrift` gem, which is a dependency of the `fluent-plugin-scribe` gem, fails to build on darwin:

```
> nix-build -A fluentd
these derivations will be built:
  /nix/store/irvlx6xx5yymif2247hkfgq0cx75ms4j-ruby2.5.5-thrift-0.8.0.drv
  /nix/store/gp1iw3v7ingikx5harln5s3829q1933l-ruby2.5.5-fluent-plugin-scribe-1.0.0.drv
  /nix/store/88470443nlgm4n8n31c1jzv848xcyr92-fluentd-1.4.2.drv
building '/nix/store/irvlx6xx5yymif2247hkfgq0cx75ms4j-ruby2.5.5-thrift-0.8.0.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
buildFlags:
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/ph4q87g4snpydi239sm2n4b6s1gch063-ruby2.5.5-thrift-0.8.0/lib/ruby/gems/2.5.0/bin
  Gem home: /nix/store/ph4q87g4snpydi239sm2n4b6s1gch063-ruby2.5.5-thrift-0.8.0/lib/ruby/gems/2.5.0
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/gw140sv942w31y3nv20z6g57kfkp0nqs-thrift-0.8.0.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/ph4q87g4snpydi239sm2n4b6s1gch063-ruby2.5.5-thrift-0.8.0/lib/ruby/gems/2.5.0/gems/thrift-0.8.0/ext
/nix/store/ndj1xf013zgl6kmgvhhlgcv1d1b4zwfz-ruby-2.5.5/bin/ruby -r ./siteconf20190410-74726-b1cbbc.rb extconf.rb
checking for strlcpy() in string.h... yes
creating Makefile

current directory: /nix/store/ph4q87g4snpydi239sm2n4b6s1gch063-ruby2.5.5-thrift-0.8.0/lib/ruby/gems/2.5.0/gems/thrift-0.8.0/ext
make "DESTDIR=" clean

current directory: /nix/store/ph4q87g4snpydi239sm2n4b6s1gch063-ruby2.5.5-thrift-0.8.0/lib/ruby/gems/2.5.0/gems/thrift-0.8.0/ext
make "DESTDIR="
compiling binary_protocol_accelerated.c
compiling compact_protocol.c
compiling memory_buffer.c
compiling protocol.c
compiling strlcpy.c
In file included from strlcpy.c:20:
./strlcpy.h:28:15: error: expected parameter declarator
extern size_t strlcpy(char *, const char *, size_t);
              ^
/nix/store/mkfq1a1i6n66fahlcjvw890xj32zvlqp-Libsystem-osx-10.11.6/include/secure/_string.h:105:44: note: expanded from macro 'strlcpy'
  __builtin___strlcpy_chk (dest, src, len, __darwin_obsz (dest))
                                           ^
/nix/store/mkfq1a1i6n66fahlcjvw890xj32zvlqp-Libsystem-osx-10.11.6/include/secure/_common.h:39:62: note: expanded from macro '__darwin_obsz'
#define __darwin_obsz(object) __builtin_object_size (object, _USE_FORTIFY_LEVEL > 1 ? 1 : 0)
                                                             ^
/nix/store/mkfq1a1i6n66fahlcjvw890xj32zvlqp-Libsystem-osx-10.11.6/include/secure/_common.h:30:32: note: expanded from macro '_USE_FORTIFY_LEVEL'
#    define _USE_FORTIFY_LEVEL 2
                               ^
In file included from strlcpy.c:20:
./strlcpy.h:28:15: error: expected ')'
...
```

[The fix]( https://stackoverflow.com/a/36523125) is probably to pass `--with-cppflags=\"-D_FORTIFY_SOURCE=0 -Wno-shift-negative-value\"` to `gem install`. 

How do I pass that option to the [`thrift` derivation](https://github.com/NixOS/nixpkgs/blob/27c85662ae50a91c45b5679e15d18f063f7cd6c8/pkgs/tools/misc/fluentd/gemset.nix#L468:L477)?
