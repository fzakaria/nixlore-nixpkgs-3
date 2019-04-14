From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-8.4: fix build targeting arm
Date: Sun, 14 Apr 2019 05:30:23 +0000
Message-ID: <51307.rc275141116@nixpkgs.nixlore.dev>
In-Reply-To: <51307.rc240785963@nixpkgs.nixlore.dev>
References: <51307@nixpkgs.nixlore.dev> <51307.rc240785963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51307#discussion_r275141116
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.4.nix b/pkgs/development/compilers/ghc/8.4.4.nix
> @@ -109,7 +109,11 @@ stdenv.mkDerivation (rec {
>        name = "D4388.diff";
>        sha256 = "0w6sdcvnqjlnlzpvnzw20b80v150ijjyjvs9548ildc1928j0w7s";
>      })
> -    ++ stdenv.lib.optional stdenv.isDarwin ./backport-dylib-command-size-limit.patch;
> +    ++ stdenv.lib.optional stdenv.isDarwin ./backport-dylib-command-size-limit.patch
> +    ++ stdenv.lib.optional (targetPlatform.isAarch32 || targetPlatform.isAarch64) (fetchpatch {
> +      url = "https://git.haskell.org/ghc.git/patch/d8495549ba9d194815c2d0eaee6797fc7c00756a";
> +      sha256 = "1czx12qcl088vjn7mqxvyja4b2ia2n09c28br8c777fd0xk069pm";

hmm, seems to have been merged anyway, I guess this isn't a problem...
