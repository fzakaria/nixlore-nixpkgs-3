From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 10:13:49 +0000
Message-ID: <581672.rc5096784906@nixpkgs.nixlore.dev>
In-Reply-To: <581672.patch.e79974aad11a@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.patch.e79974aad11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5096784906
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230101349.I05c1yMn1pCgLblPhUC8lIx4WMfOFaglqf1RE3bjS34@z>

> diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
> @@ -29,12 +36,48 @@ buildGo127Module (finalAttrs: {
> [...]
> +      '';
> +    };
> +
>      tests = { inherit (nixosTests) unpackerr; };
> -    updateScript = nix-update-script { };
> +
> +    updateScript = nix-update-script {
> +      extraArgs = lib.cli.toCommandLineGNU { } { subpackage = "frontend"; };

Nit: not usually spelled this way 🤷.
