From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to revive rpm-14.3 alongside rpm-14.4
Date: Mon, 21 May 2018 10:28:03 +0000
Message-ID: <40683.c390616324@nixpkgs.nixlore.dev>
In-Reply-To: <40683@nixpkgs.nixlore.dev>
References: <40683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40683#issuecomment-390616324
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple THanks for the reply.
Not Sure if that supposed to be a major release but here are the release highlights:

> Highlights include:
Major revamp of debuginfo packages
Major macro engine changes to sanitize and improve the “language”
Major rewrite of package/header reading and signature checking to utilize a single codepath

I m trying to override rpm for my specific package as you suggested. I m declaring it as follow 
```nixpkgs.config.packageOverrides = with pkgs; pkgs: {
       rpm413 = lib.overrideDerivation rpm (a: rec {
         name = "rpm-${version}";
         version = "4.13.0.1";
         src = fetchurl {
            url = "http://ftp.rpm.org/releases/rpm-4.13.x/rpm-${version}.tar.bz2";
            sha256 = "27fc7ba7d419622b1ce34d6507aa70b0808bc344021d298072a0c2ec165f9b0d";
         };
     })
};```


when building i get the following error: 


> /nix/store/fnvms0cfcl0frbbmcp90zka14g6brbl9-libbfd-2.30-dev/include/bfd.h:35:2: error: #error config.h must be included before this header
 #error config.h must be included before this header
  ^~~~~
make[2]: *** [Makefile:1146: tools/sepdebugcrcfix.o] Error 1
make[2]: Leaving directory '/build/rpm-4.13.0.1'
make[1]: *** [Makefile:1376: all-recursive] Error 1
make[1]: Leaving directory '/build/rpm-4.13.0.1'
make: *** [Makefile:756: all] Error 2
builder for '/nix/store/ni0np78gqbq97yl5hs4yrpl6yqf05g8q-rpm-4.13.0.1.drv' failed with exit code 2

Am I doing something wrong ?
