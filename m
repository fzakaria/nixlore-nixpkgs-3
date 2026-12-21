From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Mon, 21 Dec 2026 23:15:41 +0000
Message-ID: <605735.rc5009302359@nixpkgs.nixlore.dev>
In-Reply-To: <605735.patch.896f653dcfc1@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev> <605735.patch.896f653dcfc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#discussion_r5009302359
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231541.iHDUwcVbWAePO2BgI72SSP2OK2Q66bUGpJ2MAiaw7E0@z>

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

```console
$ server=$(nix build --no-link --print-out-paths '.#kicad-mcp-server') &&
  ls -l "$server/lib/kicad-mcp-server/gui_driver_plugin/plugins/driver.py"
ls: cannot access '/nix/store/79izlhwxx7kj2hs6g58r2bqlfj3m5iw7-kicad-mcp-server-2.10.0/lib/kicad-mcp-server/gui_driver_plugin/plugins/driver.py': No such file or directory
```
