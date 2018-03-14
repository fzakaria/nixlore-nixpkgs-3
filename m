From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Wed, 14 Mar 2018 07:27:55 +0000
Message-ID: <35841.rc174370656@nixpkgs.nixlore.dev>
In-Reply-To: <35841.rc174305246@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev> <35841.rc174305246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r174370656
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -95,8 +95,9 @@ let
>      (assertOnlyFields [
>        "Description" "DHCP" "DHCPServer" "IPForward" "IPMasquerade" "IPv4LL" "IPv4LLRoute"
>        "LLMNR" "MulticastDNS" "Domains" "Bridge" "Bond" "IPv6PrivacyExtensions"
> +      "IPv6AcceptRA" "LinkLocalAddressing"
>      ])
> -    (assertValueOneOf "DHCP" ["both" "none" "v4" "v6"])
> +    (assertValueOneOf "DHCP" ["both" "none" "ipv4" "ipv6"])

Done :)
