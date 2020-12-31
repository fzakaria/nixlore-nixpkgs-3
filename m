From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Thu, 31 Dec 2020 14:21:17 +0000
Message-ID: <86599.rc550492764@nixpkgs.nixlore.dev>
In-Reply-To: <86599.patch.0f005c213275@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev> <86599.patch.0f005c213275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#discussion_r550492764
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/compiler/generate.sh b/pkgs/tools/graphics/ldgallery/compiler/generate.sh
> @@ -0,0 +1,14 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p cabal2nix
> +
> +# Note for maintainers: keep version in sync with the ldgallery viewer
> +TAG="v2.0"

You could extract the version from the `default.nix` itself, like this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/X11/opentabletdriver/update.sh#L11
