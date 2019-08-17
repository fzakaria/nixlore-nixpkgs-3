From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: hostapd: extend module to allow multiple APs.
Date: Sat, 17 Aug 2019 16:30:41 +0000
Message-ID: <49171.rc314952320@nixpkgs.nixlore.dev>
In-Reply-To: <49171.patch.7b9fb4663137@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev> <49171.patch.7b9fb4663137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171#discussion_r314952320
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -3,6 +3,7 @@
>  # TODO:
>  #
>  # asserts
> +#   ensure interface name is set
>  #   ensure that the nl80211 module is loaded/compiled in the kernel
>  #   wpa_supplicant and hostapd on the same wireless interface doesn't make any sense

probably the same applies for this one as well - In `networking.supplicant.<name>`, `<name>` can be separated by spaces, so matching automatically would be a bit more complicated.
