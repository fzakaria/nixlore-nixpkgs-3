From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Fix sqlite support and baked-in tags
Date: Sat, 30 Mar 2019 15:53:13 +0000
Message-ID: <58584.rc270631189@nixpkgs.nixlore.dev>
In-Reply-To: <58584.patch.7b6430984bdd@nixpkgs.nixlore.dev>
References: <58584@nixpkgs.nixlore.dev> <58584.patch.7b6430984bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58584#discussion_r270631189
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -35,12 +35,16 @@ buildGoPackage rec {
> [...]
> -      -X=main.Version=${version}
> -      ${optionalString sqliteSupport "-X=main.Tags=sqlite"}
> +  preBuild = let
> +    tags = optional pamSupport "pam"
> +        ++ optional sqliteSupport "sqlite";
> +    tagsString = concatStringsSep " " tags;
> +  in ''
> +    set -x

Do we actually need the `set -x` here?
