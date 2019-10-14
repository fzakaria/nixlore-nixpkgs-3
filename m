From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universum 1.6.0 is no longer broken
Date: Mon, 14 Oct 2019 12:28:12 +0000
Message-ID: <71094.rc334456677@nixpkgs.nixlore.dev>
In-Reply-To: <71094.patch.881979216d20@nixpkgs.nixlore.dev>
References: <71094@nixpkgs.nixlore.dev> <71094.patch.881979216d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71094#discussion_r334456677
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2255,7 +2255,7 @@ default-package-overrides:
>    - universe-instances-extended ==1.1.1
>    - universe-instances-trans ==1.1
>    - universe-reverse-instances ==1.1
> -  - universum ==1.5.0
> +  - universum ==1.6.0

This list of package versions is actually generated automatically from the list of packages in Stackage's LTS-14.  So even if you change it here, it will get changed back to 1.5.0 next time the list is generated.

It might also cause a merge conflict.  Could you go ahead and change it back to 1.5.0 for this PR?
