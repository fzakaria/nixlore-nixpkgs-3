From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: hostapd: extend module to allow multiple APs.
Date: Sat, 17 Aug 2019 16:37:09 +0000
Message-ID: <49171.rc314952527@nixpkgs.nixlore.dev>
In-Reply-To: <49171.patch.7b9fb4663137@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev> <49171.patch.7b9fb4663137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171#discussion_r314952527
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -62,97 +81,120 @@ in
>          '';
>        };
>  
> -      interface = mkOption {
> -        default = "";
> -        example = "wlp2s0";
> +      APs = mkOption {

I'm not sure if I'm so happy with the `APs = []` part - it's quite unintuitive compared to how the rest of the module system looks like, and `hostapd` too only knows about bssids and interfaces, not `APs`.

Can we make this similar to `networking.supplicant`? Having the description in `services.hostapd`, and a `services.hostapd.<(interface_)name>.*`, like `networking.supplicant.<name>.*`?

From my understanding, there can only be one `hostapd` process per physical interface, and configuring multiple bssids would be part of the per-interface config file, which would need to duplicated for dual/multi-band setups.
