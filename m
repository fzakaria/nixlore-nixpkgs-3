From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Wed, 07 Aug 2019 22:50:17 +0000
Message-ID: <66300.rc311794724@nixpkgs.nixlore.dev>
In-Reply-To: <66300.rc311789032@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev> <66300.rc311789032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#discussion_r311794724
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -391,6 +414,7 @@ in
>            message = "networking.wireguard.interfaces.${interfaceName} peer «${peer.publicKey}» has both presharedKey and presharedKeyFile set, but only one can be used.";
>          }) all_peers;
>  
> +    networking.firewall.checkReversePath = "loose";

A good question.
