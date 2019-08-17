From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: hostapd: extend module to allow multiple APs.
Date: Sat, 17 Aug 2019 16:32:58 +0000
Message-ID: <49171.rc314952398@nixpkgs.nixlore.dev>
In-Reply-To: <49171.patch.7b9fb4663137@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev> <49171.patch.7b9fb4663137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171#discussion_r314952398
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -62,97 +81,120 @@ in
> [...]
> +
> +          options = {
> +
> +            interface = mkOption {
> +              default = "";
> +              example = "wlp2s0";
> +              description = ''
> +                The interfaces <command>hostapd</command> will use.

This should be singular.
