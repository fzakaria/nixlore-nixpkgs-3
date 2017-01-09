From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: More common updater script implementations
Date: Mon, 09 Jan 2017 14:35:14 +0000
Message-ID: <21766.rc95165584@nixpkgs.nixlore.dev>
In-Reply-To: <21766.rc95164697@nixpkgs.nixlore.dev>
References: <21766@nixpkgs.nixlore.dev> <21766.rc95164697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21766#discussion_r95165584
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/common-updater/update-source-version b/maintainers/scripts/common-updater/update-source-version
> @@ -0,0 +1,97 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell --pure -p bash nix coreutils gawk gnused -i bash
> +set -e
> +
> +# FIXME: It's dumb that this is needed.

Otherwise this happens (on NixOS):
````
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
./maintainers/scripts/common-updater/update-source-version: error: Couldn't evaluate 'thunderbird.meta.position' to locate the .nix file!
````
