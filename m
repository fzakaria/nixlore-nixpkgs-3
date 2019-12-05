From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildImageWithNixDb: export USER
Date: Thu, 05 Dec 2019 08:40:46 +0000
Message-ID: <74959.rc354169604@nixpkgs.nixlore.dev>
In-Reply-To: <74959.patch.52d41fb64889@nixpkgs.nixlore.dev>
References: <74959@nixpkgs.nixlore.dev> <74959.patch.52d41fb64889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74959#discussion_r354169604
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -845,6 +845,7 @@ rec {
>          echo "         be better to only have one layer that contains a nix store."
>  
>          export NIX_REMOTE=local?root=$PWD
> +        export USER=root

Actually, I think it would be better to use "nobody" and add a comment to explain why it is required:/
