From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Thu, 08 Aug 2019 06:38:08 +0000
Message-ID: <66300.rc311875221@nixpkgs.nixlore.dev>
In-Reply-To: <66300.patch.9c70692ce04b@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev> <66300.patch.9c70692ce04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#discussion_r311875221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -98,6 +98,19 @@ let
> [...]
>        };
>  
> +      fwmark = mkOption {
> +        default = null;
> +        example = 51820;
> +        type = types.nullOr types.int;
> +        description = ''
> +          Mark packets with this value in fwmark.

Which packets does it mark? Overlay or underlay?
