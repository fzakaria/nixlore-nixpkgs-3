From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Thu, 22 Oct 2026 15:33:18 +0000
Message-ID: <576743.rc4350316483@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4349995523@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4349995523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4350316483
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022153318.Q3ZIzmkqgUbdEeQgrZFiupIFPGZlHwBF8YMas1I0S0c@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  helix,
> +  removeReferencesTo,
> +  installShellFiles,
> +  git,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (

I already reuse Helix where it fits: the grammars come from helix, so the overlays and fixes are shared.

Overriding the whole package like Steelix doesn't work well, because mitos renamed things Helix hardcodes. The binary is ms instead of hx, the env vars are MITOS_* instead of HELIX_*, and grammars use .dylib on Darwin. Also, the Helix runtime requires every locked grammar to exist in nixpkgs, and mitos currently has 8 that don't. I'd end up overriding almost every attribute, so a standalone buildRustPackage seemed simpler.
