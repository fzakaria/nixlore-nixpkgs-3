From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fusion inventory: 2.3.18 -> 2.3.21, misc. fixes
Date: Wed, 29 Nov 2017 13:48:03 +0000
Message-ID: <32135.rc153790888@nixpkgs.nixlore.dev>
In-Reply-To: <32135.rc153656480@nixpkgs.nixlore.dev>
References: <32135@nixpkgs.nixlore.dev> <32135.rc153656480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32135#discussion_r153790888
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/fusion-inventory/default.nix b/pkgs/servers/monitoring/fusion-inventory/default.nix
> @@ -1,18 +1,56 @@
> [...]
> +      sha256 = "17bjv7zyhcfjjq7yg5p5089jymn2fp2kd5kaldv4y0wyhy7ij3ad";
> +    })
> +    ];
>  
>    postPatch = ''
> +    # The os-release patch file contains a rename, but patch does not apply this correctly
> +    mv lib/FusionInventory/Agent/Task/Inventory/Linux/Distro/LSB.pm \
> +       lib/FusionInventory/Agent/Task/Inventory/Linux/Distro/OSRelease.pm

Thanks for the hint, ``fetchurl`` indeed works better.
