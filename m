From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Fri, 22 Mar 2019 18:06:35 +0000
Message-ID: <57611.rc268282999@nixpkgs.nixlore.dev>
In-Reply-To: <57611.rc268282128@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.rc268282128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268282999
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -95,13 +95,25 @@ stageFuns: let
> [...]
> +            if args.stdenv.targetPlatform == args.stdenv.hostPlatform
> +            then pkgsBuildHost
> +            else assert args.stdenv.hostPlatform == args.stdenv.buildPlatform; thisStage;
> +          pkgsHostHost =
> +            if args.stdenv.hostPlatform == args.stdenv.targetPlatform
> +            then thisStage
> +            else assert args.stdenv.buildPlatform == args.stdenv.hostPlatform; pkgsBuildHost;
> +          pkgsTargetTarget = nextStage;

But if we ever had any stages that were canadian cross (build != host != target) then we would need more stages, as no {linear, sliding window}-generated stage would fit `pkgsBuildTarget` or `pkgsHostHost`. This relates to those two being conditionally hacked together above from the linear ones, while the rest are statically chosen.
