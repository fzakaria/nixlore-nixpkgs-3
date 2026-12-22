From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 15:45:05 +0000
Message-ID: <604293.rc5019787276@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014123413@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014123413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5019787276
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222154505.irw6LVDI-rfgmakpP8Ej3LkbMnvJr1Jqo1Qwa5iqxto@z>

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -1,12 +1,29 @@
> [...]
> +  aws-lc,
>    pkg-config,
>    zstd,
>    nix-update-script,
>    nixosTests,
>  }:
> +let
> +  # As per the Pumpkin flake.nix:

Absolutely, tell me if the new version matches what you had in mind
