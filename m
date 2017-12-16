From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Sat, 16 Dec 2017 22:18:26 +0000
Message-ID: <32737.rc157352534@nixpkgs.nixlore.dev>
In-Reply-To: <32737.patch.d9f41a5bcee2@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev> <32737.patch.d9f41a5bcee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#discussion_r157352534
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18824,57 +18824,13 @@ with pkgs;
> [...]
> -  };
> -
> -  coqPackages_8_5 = mkCoqPackages coqPackages_8_5 coq_8_5;
> -  coqPackages_8_6 = mkCoqPackages coqPackages_8_6 coq_8_6;
> -  coqPackages_8_7 = mkCoqPackages coqPackages_8_7 coq_8_7;
> -  coqPackages = coqPackages_8_6;
> -  coq = coqPackages.coq;
> +  inherit (coqLib)

May you `inherit (callPackage ./coq-packages.nix {})` to avoid confusing naming. (Due to `coqLib = ./coq-packages ≠ coqPackages`.)
