From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Sat, 22 Dec 2018 19:42:07 +0000
Message-ID: <51803.rc243744715@nixpkgs.nixlore.dev>
In-Reply-To: <51803.patch.353a2b879a5e@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev> <51803.patch.353a2b879a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#discussion_r243744715
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -400,6 +408,12 @@ in {
>            networking.networkmanager.dns = "dnsmasq"
>          '';
>        }
> +      { assertion = !config.networking.wireless.iwd.enable;

Would it be better to combine this assertion with the first one, since they're both trying to do the same thing albeit for different packages.

Also, if I'm not wrong, using iwd as the backend still requires `iwd.service` to be started as well?
