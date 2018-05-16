From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] systemd.network: module fixes
Date: Wed, 16 May 2018 09:16:37 +0000
Message-ID: <40573.rc188556573@nixpkgs.nixlore.dev>
In-Reply-To: <40573.rc188515174@nixpkgs.nixlore.dev>
References: <40573@nixpkgs.nixlore.dev> <40573.rc188515174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40573#discussion_r188556573
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -96,7 +96,7 @@ let
>        "Description" "DHCP" "DHCPServer" "IPForward" "IPMasquerade" "IPv4LL" "IPv4LLRoute"
>        "LLMNR" "MulticastDNS" "Domains" "Bridge" "Bond" "IPv6PrivacyExtensions"
>      ])
> -    (assertValueOneOf "DHCP" ["both" "none" "v4" "v6"])

ah, wasn't aware they are still being parsed correctly. Will update the commit message.
