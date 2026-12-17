From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.13.c2ee748
Date: Thu, 17 Dec 2026 17:55:47 +0000
Message-ID: <595697.rc4966665265@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.f58b04995710@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.f58b04995710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4966665265
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217175547.20bojMzG49a2kSc9fAVTC4R2YpgdeTsyv5EoEGLLkb0@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  verusfmt,
> +  z3,
> +  zstd,
> +  withSingular ? false,
> +}:
> +
> +let
> +  inherit (rustPackages_1_100) cargo rustPlatform rustc;

why exactly this version? What happens with the default? Please add at least a comment, explaining, what's going on here.
