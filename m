From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd: Allow RequiredForOnline field in [Link] section
Date: Mon, 23 Jul 2018 02:32:07 +0000
Message-ID: <39613.rc204269720@nixpkgs.nixlore.dev>
In-Reply-To: <39613.patch.65c1cfce3f72@nixpkgs.nixlore.dev>
References: <39613@nixpkgs.nixlore.dev> <39613.patch.65c1cfce3f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39613#discussion_r204269720
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -146,12 +146,13 @@ let
> [...]
> -      "MACAddress" "MTUBytes" "ARP" "Unmanaged"
> +      "MACAddress" "MTUBytes" "ARP" "Unmanaged" "RequiredForOnline"
>      ])
>      (assertMacAddress "MACAddress")
>      (assertByteFormat "MTUBytes")
>      (assertValueOneOf "ARP" boolValues)
>      (assertValueOneOf "Unmanaged" boolValues)
> +    (assertValueOneOf "RquiredForOnline" boolValues)

@Mic92 @bgamari I’m sure this should’ve been `RequiredForOnline`, with an _e_. (Given that total my experience with Nix is about six hours, I don’t know why or whether it builds with the typo. Sorry for not writing a patch.)
