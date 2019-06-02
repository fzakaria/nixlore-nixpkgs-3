From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Sun, 02 Jun 2019 01:48:58 +0000
Message-ID: <62325.rc289623525@nixpkgs.nixlore.dev>
In-Reply-To: <62325.patch.1de35c7f5ecb@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev> <62325.patch.1de35c7f5ecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#discussion_r289623525
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -229,8 +229,61 @@ let
>          '';
>        };
>  
> +  generatePeerUnit = { interfaceName, interfaceCfg, peer }:
> +    let
> +      keyToUnitName = replaceChars
> +        [ "/" "-"    " "     "+"     "="      ]
> +        [ "-" "\\x2d" "\\x20" "\\x2b" "\\x3d" ];

Any reason you didn't use `utils.escapeSystemdPath` here?
