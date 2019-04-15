From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove yarn2nix, see #20637
Date: Mon, 15 Apr 2019 09:45:33 +0000
Message-ID: <58424.rc275283303@nixpkgs.nixlore.dev>
In-Reply-To: <58424.rc272823902@nixpkgs.nixlore.dev>
References: <58424@nixpkgs.nixlore.dev> <58424.rc272823902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58424#discussion_r275283303
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6513,9 +6513,9 @@ in
>    yaft = callPackage ../applications/misc/yaft { };
>  
>    yarn = callPackage ../development/tools/yarn  { };
> -
> -  yarn2nix = callPackage ../development/tools/yarn2nix { };
> -  inherit (yarn2nix) mkYarnPackage;
> +  
> +  yarn2nix = throw "Use upstream https://github.com/moretea/yarn2nix";

1. This doesn't lock down the revision, so this will break as soon as something new is pushed to Yarn2nix's `master`.
2. Nixpkgs doesn't allow importing from the output of derivations (such as fetches), since Hydra doesn't support that.
