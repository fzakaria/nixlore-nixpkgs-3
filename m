From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 07 Aug 2020 12:59:26 +0000
Message-ID: <79370.rc467024303@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc463913272@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc463913272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r467024303
X-GitHub-Login: sorki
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

Looks good, thanks! I'll try to incorporate this and switch to `attrsOf` since the `name` is exactly `attr` name. Best to do it now rather than introducing another breaking change later.
