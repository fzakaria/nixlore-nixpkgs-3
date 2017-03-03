From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager service: support changing the mac-address
Date: Fri, 03 Mar 2017 22:32:27 +0000
Message-ID: <23464.rc104256044@nixpkgs.nixlore.dev>
In-Reply-To: <23464.patch.418b55ebdb33@nixpkgs.nixlore.dev>
References: <23464@nixpkgs.nixlore.dev> <23464.patch.418b55ebdb33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464#discussion_r104256044
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -140,6 +144,34 @@ in {
> [...]
> +          <literal>random</literal>: generate a randomized value upon each connect.
> +          <literal>stable</literal>: generate a stable, hashed MAC address.
> +          See <link xlink:href="https://blogs.gnome.org/thaller/2016/08/26/mac-address-spoofing-in-networkmanager-1-4-0/">MAC Address Spoofing in NetworkManager 1.4.0 – Thomas Haller's Blog</link> for more information.
> +        '';
> +      };
> +
> +      wifi.macAddress = mkOption {
> +        type = types.nullOr (types.either types.str (types.enum ["permanent" "preserve" "random" "stable"]));

Looks like the `type` is exactly the same as for the above option; perhaps it could be factored out and re-used.
