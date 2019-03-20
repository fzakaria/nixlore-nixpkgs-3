From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Wed, 20 Mar 2019 14:35:24 +0000
Message-ID: <57611.rc267370805@nixpkgs.nixlore.dev>
In-Reply-To: <57611.rc267123097@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.rc267123097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r267370805
X-GitHub-Login: Ericson2314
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

Yes. I should make that clear I'm saying would there be more than one it wouldn't matter.
