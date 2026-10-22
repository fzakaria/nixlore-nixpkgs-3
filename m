From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitos: init at 0.3.0
Date: Thu, 22 Oct 2026 15:05:50 +0000
Message-ID: <576743.rc4349995523@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.900a006b644a@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.900a006b644a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4349995523
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022150550.Euf_y9oEL0V4GVJrG47Q_VYgsDfn5zlF5sGGfZEdmUU@z>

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

Any reason to not `.override()` Helix like Steelix? These two may diverge in the future but they are mostly compatible for now, should keep things a bit simpler.
