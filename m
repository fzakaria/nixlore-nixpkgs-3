From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 07 Aug 2020 13:47:47 +0000
Message-ID: <79370.rc467051498@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc463913272@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc463913272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r467051498
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -38,14 +145,29 @@ in {
> [...]
> +              { name = "pps"; dtsFile = ./dts/pps.dts; }
> +              { name = "spi";
> +                dtsText = "...";
> +              }
> +              { name = "precompiled"; dtboFile = ./dtbos/example.dtbo; }
> +            ]
> +          '';
> +          type = types.listOf overlayType;

I think the order in which overlays are applied could matter - for example if I include `vendor.dtb`, which adds a device with some sensible defaults, and then `customization.dtb`, which overwrites some of these with my specific configuration.

Though I have to admit I'm not actually doing this right now, but it's a use-case I could imagine. IMO it would be better to leave this as a list until the ordering issue mentioned above is figured out.
