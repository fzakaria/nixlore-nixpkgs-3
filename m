From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Tue, 19 Mar 2019 22:28:22 +0000
Message-ID: <57611.rc267123097@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.70d71bbbe46e@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.70d71bbbe46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r267123097
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -70,11 +75,32 @@ let
> [...]
> +    pkgsBuildTarget = withFallback adjacentPackages.pkgsBuildTarget;
> +    pkgsHostHost = withFallback adjacentPackages.pkgsHostHost;
> +    pkgsHostTarget = self // { recurseForDerivations = false; }; # always `self`
> +    pkgsTargetTarget = withFallback adjacentPackages.pkgsTargetTarget;
> +
> +    # Older names for package sets. Use these when only the host platform of the
> +    # package set matter (i.e. use `buildPackages` where any of `pkgsBuild*`
> +    # would do, and `targetPackages` when any of `pkgsTarget*` would do.)

There’s only one pkgsTarget* right?
