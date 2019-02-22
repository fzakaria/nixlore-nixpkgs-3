From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Fri, 22 Feb 2019 19:52:18 +0000
Message-ID: <51803.rc259488551@nixpkgs.nixlore.dev>
In-Reply-To: <51803.rc243744715@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev> <51803.rc243744715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#discussion_r259488551
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -400,6 +408,12 @@ in {
>            networking.networkmanager.dns = "dnsmasq"
>          '';
>        }
> +      { assertion = !config.networking.wireless.iwd.enable;

@eadwu How can the service be started? I booted this in a VM and the daemon wasn't started.
