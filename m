From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-desktop: init at 0.5.20
Date: Wed, 23 Dec 2026 05:57:44 +0000
Message-ID: <604161.rc5028381222@nixpkgs.nixlore.dev>
In-Reply-To: <604161.rc5021932089@nixpkgs.nixlore.dev>
References: <604161@nixpkgs.nixlore.dev> <604161.rc5021932089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604161#discussion_r5028381222
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-desktop/update.sh b/pkgs/by-name/pa/paper-desktop/update.sh
> @@ -0,0 +1,42 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash --pure -p cacert curl yq nix
> +
> +set -euo pipefail
> +
> +cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
> +
> +base_url="https://download.todesktop.com/2601167vjw8xe"

You are right that the bare prefix does not load — it is only a CDN path prefix. I renamed it to `todesktop_base` and added a comment in `update.sh` clarifying that only paths under it serve files.

AI assistance disclosure: this reply was prepared with OpenCode using DeepSeek V4.1 Flash 1214 Free.
