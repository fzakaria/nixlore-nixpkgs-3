From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Fri, 30 Oct 2015 22:06:29 +0000
Message-ID: <9809.c152661578@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-152661578
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, just for starters, after starting over from a clean slate (removed all traces of nixpkgs from my system, then installed nix-1.10 from the install script on https://nixos.org/nix, Xcode 7.1 and CLI tools are present), building Nix head fails:

``` shell
checking whether Perl is recent enough... yes
checking for the Perl installation prefix... ${exec_prefix}/lib/perl5/site_perl/5.20.2/darwin-2level
checking for cat... /nix/store/vwyalibj4ml22gcniih6laf2ld37vbi9-coreutils-8.24/bin/cat
checking for tr... /nix/store/vwyalibj4ml22gcniih6laf2ld37vbi9-coreutils-8.24/bin/tr
checking for openssl... /nix/store/83za6xpr2jw6s93fxz4n3hf0fqdn6hcd-openssl-1.0.1p/bin/openssl
checking for pkg-config... /nix/store/d0fnz0f5kkiymiyjxyp0q8qkclibv98h-pkg-config-0.28/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for OPENSSL... yes
checking for BZ2_bzWriteOpen in -lbz2... yes
checking bzlib.h usability... yes
checking bzlib.h presence... yes
checking for bzlib.h... yes
checking for SQLITE3... yes
checking for LIBCURL... yes
checking for SODIUM... yes
checking for LIBLZMA... no
configure: error: Package requirements (liblzma) were not met:

No package 'liblzma' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables LIBLZMA_CFLAGS
and LIBLZMA_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
build time elapsed:  0m0.083s 0m0.068s 0m3.731s 0m2.171s
builder for ‘/nix/store/x7rv5ar8yq5ayqdzl850z9m9gkj37m9l-nix-tarball-1.11pre1234_abcdef.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/c8x6g910wd3vnznr3w566nm54qp8mzlp-nix-1.11pre1234_abcdef.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/c8x6g910wd3vnznr3w566nm54qp8mzlp-nix-1.11pre1234_abcdef.drv’ failed
```

edit: command line was

``` shell
nix-env -f release.nix -iA build.x86_64-darwin --option build-use-chroot false
```
