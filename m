From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Sun, 31 Mar 2019 14:30:22 +0000
Message-ID: <57947.rc270669174@nixpkgs.nixlore.dev>
In-Reply-To: <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.patch.fb883a58df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r270669174
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -51,18 +60,15 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -  # Since these are unmodified binaries from Intel, they do not depend on stdenv
> -  # and we can make them fixed-output derivations for cache efficiency.
> -  outputHashAlgo = "sha256";
> -  outputHashMode = "recursive";
> -  outputHash = if stdenvNoCC.isDarwin
> -    then "00d49ls9vcjan1ngq2wx2q4p6lnm05zwh67hsmj7bnq43ykrfibw"
> -    else "1amagcaan0hk3x9v7gg03gkw02n066v4kmjb32yyzsy5rfrivb1a";
> -

This package is huge (~600-700MB), and since it's just a straight RPM unpack on Linux with no other runtime dependencies, we were computing the output hash to avoid package rebuilds + re-downloads on changes to tools like `rpmextract`, `stdenvNoCC`, etc.  Since the Darwin package now depends on `tbb` we can't do that for Darwin anymore, but it seems reasonable to leave it in for Linux.  Perhaps we should keep these attributes for Linux via an optional dictionary merge?
