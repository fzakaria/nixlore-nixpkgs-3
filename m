From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 14 Jun 2019 03:39:15 +0000
Message-ID: <63108.rc293649846@nixpkgs.nixlore.dev>
In-Reply-To: <63108.patch.671e53af6736@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev> <63108.patch.671e53af6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#discussion_r293649846
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -p nix-prefetch-scripts luarocks-nix -i bash
> +#!nix-shell -p parallel nix-prefetch-scripts luarocks-nix -i bash

Didn't you want to add a shell-luarocks.nix to force using the one from the same nixpkgs ?
