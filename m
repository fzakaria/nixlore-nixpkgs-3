From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Thu, 01 Jun 2017 07:17:19 +0000
Message-ID: <26275.rc119542853@nixpkgs.nixlore.dev>
In-Reply-To: <26275.rc119478522@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev> <26275.rc119478522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#discussion_r119542853
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binaryBuild.nix b/pkgs/development/compilers/rust/binaryBuild.nix
> @@ -0,0 +1,106 @@
> [...]
> +, versionType
> +, bootstrapping
> +}:
> +
> +let
> +  inherit (stdenv.lib) optionalString;
> +
> +  platform = if stdenv.system == "x86_64-linux"

I'll remove the duplication.

I claim that adding binary nightly builds for other platforms is outside the scope of this diff (they don't exist before this diff either).
