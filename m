From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Wed, 06 Jan 2021 16:20:48 +0000
Message-ID: <88006.rc552770552@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r552770552
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/generate-mono-deps.sh b/pkgs/development/tools/godot/generate-mono-deps.sh
> @@ -0,0 +1,56 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p coreutils dotnet-sdk nix jq
> +# Script to generate the mono-deps.nix file.
> +set -e
> +
> +# Check for dotnet2nix.

Instead of this can we enter a shell with `dotnet2nix`, so that the user doesn't need to install it manually?
