From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Thu, 06 Aug 2020 23:54:18 +0000
Message-ID: <79370.rc466746086@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc463913272@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc463913272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r466746086
X-GitHub-Login: infinisil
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

Hm true. I plan to make an RFC to deprecate `listOf` types (as good as possible) in favor of `attrsOf`. Ordering of values is one of the few things I haven't quite figured out yet.
