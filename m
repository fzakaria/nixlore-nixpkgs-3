From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Tue, 22 Dec 2026 01:33:29 +0000
Message-ID: <605735.rc5010417388@nixpkgs.nixlore.dev>
In-Reply-To: <605735.rc5009302359@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev> <605735.rc5009302359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#discussion_r5010417388
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad-mcp-server/package.nix b/pkgs/by-name/ki/kicad-mcp-server/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  # That backend drives pcbnew itself rather than going through KiCad's own
> +  # wrapper, so it needs the same library path variables: the stock library
> +  # tables are written in terms of them, and its fallbacks are FHS paths.
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/kicad-mcp-server
> +    cp -r dist python config node_modules package.json $out/lib/kicad-mcp-server/

> ````
> $ server=$(nix build --no-link --print-out-paths '.#kicad-mcp-server') &&
>   ls -l "$server/lib/kicad-mcp-server/gui_driver_plugin/plugins/driver.py"
> ```

I don't understand why do you expect to find there something. What's this path supposed to be?
