From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 01:02:11 +0000
Message-ID: <53163.rc244653161@nixpkgs.nixlore.dev>
In-Reply-To: <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244653161
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/default.nix b/pkgs/games/openra-mods/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      cp packaging/linux/mod_''${size}.png "$out/share/icons/hicolor/''${size}/apps/openra-${mod.name}.png"
> +    done
> +  '';
> +
> +  dontStrip = true;
> +
> +  meta = {
> +    description = mod.description;

```inherit (mod) description;```
