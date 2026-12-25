From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: 2.7.2 -> 3.1.2; python3Packages.wgpu: 0.32.0 -> 0.33.0
Date: Fri, 25 Dec 2026 20:24:37 +0000
Message-ID: <607278.rc5056977456@nixpkgs.nixlore.dev>
In-Reply-To: <607278.rc5056938898@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev> <607278.rc5056938898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278#discussion_r5056977456
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
> @@ -9,27 +9,30 @@
> [...]
> -    tag = "v${version}";
> -    hash = "sha256-ht9oFB1pQu+NGQ7CIE+5iWM6NSd8gpgrSgeclGDZJDs=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HebP5V5wXQK3laWOQtdgatRA+JJH3XlDOBBgJhTZSL0=";
>    };
>  
>    postPatch = ''
> -    rm -r rendercanvas/__pyinstaller

Otherwise, pytest fails with:
```
rendercanvas/__pyinstaller - ModuleNotFoundError: No module named 'PyInstaller'
```
