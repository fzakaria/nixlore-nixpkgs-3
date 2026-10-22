From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitos: init at 0.4.0
Date: Thu, 22 Oct 2026 15:05:50 +0000
Message-ID: <576743.rc4349995523@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.f9bc18d0aec1@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.f9bc18d0aec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4349995523
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022150550.8pfVPKDy7R7u4m9guyawoYx99zCPUjIGfxH0XFh492I@z>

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
