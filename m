From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idrisPackages.optparse: init at 2016-06-18 [wip]
Date: Thu, 06 Oct 2016 04:27:49 +0000
Message-ID: <19018.c251864263@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018#issuecomment-251864263
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, my PR was accepted so I've rebased and squashed! 

Now I'm getting a new error that I don't understand (I've included Bifunctors in the build inputs, after all). 

```
these derivations will be built:
  /nix/store/7pk6h9n46sg9zscm0c2d515klrs7cyck-optparse-2016-06-18.drv
building path(s) ‘/nix/store/0ky18pmsw504rap2zfypxydi5hv6ckl8-optparse-2016-06-18’
'/tmp/nix-build-optparse-2016-06-18.drv-0/idris-libs/prelude' -> '/nix/store/wj89pdqx99xl5fpy9y48m88ir5qhjlcr-prelude/lib/idris-0.12.3/prelude'
'/tmp/nix-build-optparse-2016-06-18.drv-0/idris-libs/base' -> '/nix/store/8dalawpd8brv47pap8pjcizlccmfzv1b-base/lib/idris-0.12.3/base'
'/tmp/nix-build-optparse-2016-06-18.drv-0/idris-libs/effects' -> '/nix/store/gy70g6rfyskvp1d2nahy7qcscjldpzh8-effects/lib/idris-0.12.3/effects'
'/tmp/nix-build-optparse-2016-06-18.drv-0/idris-libs/lens' -> '/nix/store/y6pnqk2dqdpa7zkddxsfi9smrsm3gqsd-lens-2016-10-05/lib/idris-0.12.3/lens'
'/tmp/nix-build-optparse-2016-06-18.drv-0/idris-libs/bifunctors' -> '/nix/store/bq0rxsq81clrz81v3ycgzx15vxrhj0s7-bifunctors-2016-08-10/lib/idris-0.12.3/bifunctors'
'/tmp/nix-build-optparse-2016-06-18.drv-0/idris-libs/wlpprint' -> '/nix/store/0dcwg3dm911zmncd86mxj0ksqbn3pch0-wl-pprint-2016-09-28/lib/idris-0.12.3/wlpprint'
unpacking sources
unpacking source archive /nix/store/v1s6sy191sz2kwrc4bl05hf2f09zwywf-optparse-idris-ad0490ff0fa0e623d03cde1f49a4adffc6f9362f-src
source root is optparse-idris-ad0490ff0fa0e623d03cde1f49a4adffc6f9362f-src
patching sources
configuring
building
Type checking ./Options/Applicative/Maybe.idr
Can't find import Data/Bifunctor
builder for ‘/nix/store/7pk6h9n46sg9zscm0c2d515klrs7cyck-optparse-2016-06-18.drv’ failed with exit code 1
error: build of ‘/nix/store/7pk6h9n46sg9zscm0c2d515klrs7cyck-optparse-2016-06-18.drv’ failed
```
