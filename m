From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.39.0 -> 3.0.0
Date: Sun, 20 Dec 2026 23:04:19 +0000
Message-ID: <605242.rc4995482484@nixpkgs.nixlore.dev>
In-Reply-To: <605242.patch.70346ed513ac@nixpkgs.nixlore.dev>
References: <605242@nixpkgs.nixlore.dev> <605242.patch.70346ed513ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605242#discussion_r4995482484
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/update.sh b/pkgs/by-name/au/audiobookshelf/update.sh
> @@ -0,0 +1,9 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p nix-update nix jq
> +
> +set -euo pipefail
> +
> +nix-update audiobookshelf "$@"
> +src=$(nix-build --no-out-link -A audiobookshelf.src)
> +clientVersion=$(jq -er '.clientReactRelease | capture("^v(?<version>[0-9].*)$").version' "$src/package.json")

the client is paired to the server based on `clientReactRelease` in the package.json so this seemed like the right move.
