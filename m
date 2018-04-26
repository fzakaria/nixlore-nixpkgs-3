From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:39:44 +0000
Message-ID: <39464.rc184436113@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184418566@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184418566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184436113
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -99,7 +104,9 @@ rec {
>          ]
>          [
>            (map (drv: drv.__spliced.hostHost or drv) depsHostHost)
> -          (map (drv: drv.crossDrv or drv) buildInputs)
> +          (map (drv: drv.crossDrv or drv) (buildInputs
> +             ++ lib.optionals (doCheck && stdenv.hostPlatform == stdenv.buildPlatform) checkInputs

Probably. Depends on your answer to the previous comment.
