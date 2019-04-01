From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Mon, 01 Apr 2019 18:40:35 +0000
Message-ID: <57947.rc270999974@nixpkgs.nixlore.dev>
In-Reply-To: <57947.rc270669174@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.rc270669174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r270999974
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

Ah that's smart @veprbl!  @smaret I'll try to sketch out some code and post it in the PR, but since I don't have access to a Mac it might be a little iffy.  With the `postFetch` trick I think we can clean this up and simplify a bit for both Linux and Mac.
