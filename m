From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/zeronet:_Improved_config,_dynamic_user,_r?= =?utf-8?q?emove_static_UI=E2=80=A6?=
Date: Thu, 03 Oct 2019 06:24:54 +0000
Message-ID: <70305.rc330878981@nixpkgs.nixlore.dev>
In-Reply-To: <70305.patch.5c18c08da9fd@nixpkgs.nixlore.dev>
References: <70305@nixpkgs.nixlore.dev> <70305.patch.5c18c08da9fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70305#discussion_r330878981
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -63,60 +58,39 @@ in with lib; {
> [...]
> +        SupplementaryGroups = mkIf cfg.tor [ "tor" ];
> +        ExecStart = "${pkgs.zeronet}/bin/zeronet --config_file ${configFile}";
>        };
>      };
>    };
>  
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "zeronet" "dataDir" ] "")

In case someone has used this option:

```suggestion
    (mkRemovedOptionModule [ "services" "zeronet" "dataDir" ] "zeronet will store data by default in /var/lib/zeronet")
```
