From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.racer-mode: fix default value for RUST_SRC_PATH
Date: Mon, 28 Jan 2019 09:38:25 +0000
Message-ID: <54194.rc251337308@nixpkgs.nixlore.dev>
In-Reply-To: <54194.rc251251787@nixpkgs.nixlore.dev>
References: <54194@nixpkgs.nixlore.dev> <54194.rc251251787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54194#discussion_r251337308
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -207,6 +207,17 @@ self:
> [...]
> +          patches =
> +            (attrs.patches or []) ++ [
> +              (external.substituteAll {
> +                src = ./racer-mode/rust-src.patch;
> +                inherit (external.rustPlatform) rustcSrc;
> +              })
> +            ];
> +        }));

Done
