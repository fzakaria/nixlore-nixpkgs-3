From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Tue, 13 Mar 2018 22:29:42 +0000
Message-ID: <35841.rc174305246@nixpkgs.nixlore.dev>
In-Reply-To: <35841@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#discussion_r174305246
X-GitHub-Login: jfrankenau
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

We should also change `both` to `yes` and `none` to `no` as it was introduced in systemd/systemd@cb9fc36a1211967e8c58b0502a26c42552ac8060. However according to this [code](https://github.com/systemd/systemd/blob/539ad37f18543d436ef9839e6bec20319ada53a2/src/network/networkd-network.c#L839-L849) the old style should still work.
