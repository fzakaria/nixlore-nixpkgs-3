From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 01 Aug 2020 03:05:28 +0000
Message-ID: <79370.rc463913272@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r463913272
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

This is a breaking change like this. You can change the type to something like (untested)
```nix
types.listOf (types.coercedTo types.path (path: {
  name = baseNameOf path;
  dtboFile = path;
}) overlayType)
```

for it to be backwards compatible
