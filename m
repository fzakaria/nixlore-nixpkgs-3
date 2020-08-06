From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Thu, 06 Aug 2020 22:25:08 +0000
Message-ID: <79370.rc466718208@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc463913272@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc463913272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r466718208
X-GitHub-Login: lopsided98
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

I think this would be better as an `attrsOf` because it is much easier to override, although that is even more of a breaking change.
