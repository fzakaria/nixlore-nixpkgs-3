From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.WakaTime.vscode-wakatime: init at 1.2.3
Date: Tue, 19 Jun 2018 13:07:34 +0000
Message-ID: <42162.rc196415465@nixpkgs.nixlore.dev>
In-Reply-To: <42162.rc196312059@nixpkgs.nixlore.dev>
References: <42162@nixpkgs.nixlore.dev> <42162.rc196312059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42162#discussion_r196415465
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/wakatime/default.nix b/pkgs/misc/vscode-extensions/wakatime/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, fetchgit, vscode-utils }:
> +
> +let
> +  inherit (vscode-utils) buildVscodeMarketplaceExtension;
> +
> +  cliVer = "10.2.1";
> +  commandLineInterface = stdenv.mkDerivation {

It seems to directly call `cli.py` from the it's own internal download. The same files seem to located in `"${wakatime}/lib/python3.6/site-packages/wakatime"` so I'll try that. Should I copy over the `__pycache__` as well?
```
  ERR EROFS: read-only file system, open '/nix/store/wgic0b48qr7s0gl1540j6ivqp5z92i06-vscode-extension-WakaTime-vscode-wakatime-1.2.2/share/vscode/extensions/WakaTime.vscode-wakatime/out/wakatime-master.zip': Error: EROFS: read-only file system, open '/nix/store/wgic0b48qr7s0gl1540j6ivqp5z92i06-vscode-extension-WakaTime-vscode-wakatime-1.2.2/share/vscode/extensions/WakaTime.vscode-wakatime/out/wakatime-master.zip'
```
```
/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/bin/python3: can't open file '/nix/store/wgic0b48qr7s0gl1540j6ivqp5z92i06-vscode-extension-WakaTime-vscode-wakatime-1.2.2/share/vscode/extensions/WakaTime.vscode-wakatime/out/wakatime-master/wakatime/cli.py': [Errno 2] No such file or directory
```
