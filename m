From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Fri, 22 Jan 2021 02:13:01 +0000
Message-ID: <66741.c765065883@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-765065883
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. ~I think reverting a0d34c7 will be a reasonable short term fix if it blocking cross-compilation.~ With it reverted, XML::Parser builds:
```
$ nix-build -A pkgsCross.aarch64-multiplatform.perlPackages.XMLParser
```
But `git` doesn't, due to `perlPackages.HTMLTagCloud` failing.
```

$ nix-build -A pkgsCross.aarch64-multiplatform.git
[..]
# running Build.PL --prefix /nix/store/8wsx1bzm95vgcb04rcvwiscxryfidj7x-perl5.32.0-Module-Build-0.4231-aarch64-unknown-linux-gnu --installdirs site --config perl=/nix/store/fv6p0jsiw4iq6k9llzjg3zg93ydh8b1n-perl-5.32.0-aarch64-unknown-linux-gnu-mini/bin/perl --fullperl "/nix/store/0akzg9fx7yi2cgzlxs41fymprnnjvcrm-perl-5.32.0/bin/perl"
Checking prerequisites...
  test_requires:
    !  Couldn't find a $VERSION in prerequisite File::Temp

Checking optional features...
inc_bundling_support....disabled
  requires:
    ! inc::latest is not installed

ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
of the modules indicated above before proceeding with this installation

Attempt to reload Scalar/Util.pm aborted.
Compilation failed in require at /nix/store/3q92j7gdgh6i49knics4d3m78x8hz2ss-perl-5.32.0-aarch64-unknown-linux-gnu/lib/perl5/5.32.0/aarch64-linux/Data/Dumper.pm line 304.
Couldn't run Build.PL: No such file or directory at lib/Module/Build/Compat.pm line 341.
builder for '/nix/store/i2gz0353rd0yam3l7wcr5ljm22sp8hyz-perl5.32.0-Module-Build-0.4231-aarch64-unknown-linux-gnu.drv' failed with exit code 2
cannot build derivation '/nix/store/a43rsvfzibkghyi6gsy85xa26fkn1g0g-perl5.32.0-HTML-TagCloud-0.38-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a43rsvfzibkghyi6gsy85xa26fkn1g0g-perl5.32.0-HTML-TagCloud-0.38-aarch64-unknown-linux-gnu.drv' failed

```
