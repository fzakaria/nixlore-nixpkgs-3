From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Tue, 10 Jul 2018 13:49:57 +0000
Message-ID: <43281.rc201349350@nixpkgs.nixlore.dev>
In-Reply-To: <43281@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#discussion_r201349350
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -117,7 +118,12 @@ stdenv.mkDerivation rec {
>      ] ++ stdenv.lib.optional (stdenv.hostPlatform.libc == "musl") "NO_AFFINITY=1"
>      ++ mapAttrsToList (var: val: var + "=" + val) config;
>  
> -  patches = []; # TODO: Remove on next mass-rebuild
> +    patches = [

Why? Please add a comment.
