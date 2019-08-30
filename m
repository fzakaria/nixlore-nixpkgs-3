From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: update for the Qt5 change (#65399)
Date: Fri, 30 Aug 2019 15:45:13 +0000
Message-ID: <67727.rc319571429@nixpkgs.nixlore.dev>
In-Reply-To: <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
References: <67727@nixpkgs.nixlore.dev> <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67727#discussion_r319571429
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -102,7 +104,8 @@ python3Packages.buildPythonApplication rec {
>                  "Exec=$out/bin/electrum %u" \
>        --replace 'Exec=sh -c "PATH=\"\\$HOME/.local/bin:\\$PATH\"; electrum --testnet %u"' \
>                  "Exec=$out/bin/electrum --testnet %u"
> -  '';
> +
> +  '' + (if enableQt then "wrapQtApp $out/bin/electrum" else "");

I think this should really happen in the `postFixup` phase

```
postFixup = lib.optionalString enableQt ''
  wrapQtApp $out/bin/electrum
'';
```
