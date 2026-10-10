From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vfio: init module
Date: Sat, 10 Oct 2026 22:38:05 +0000
Message-ID: <570521.rc4239453233@nixpkgs.nixlore.dev>
In-Reply-To: <570521.patch.c9789d1cc261@nixpkgs.nixlore.dev>
References: <570521@nixpkgs.nixlore.dev> <570521.patch.c9789d1cc261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570521#discussion_r4239453233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010223805.Tx8WnNdl4A3s58nztKxENa_-aLTvlbSt16Q3uAym3NE@z>

> diff --git a/nixos/modules/virtualisation/vfio.nix b/nixos/modules/virtualisation/vfio.nix
> @@ -0,0 +1,123 @@
> [...]
> +      ];
> +
> +    };
> +
> +    warnings = lib.optional (cfg.pciIDs == [ ]) ''
> +      virtualisation.vfio is enabled but no PCI IDs were specified.
> +      No devices will be bound to vfio-pci.
> +    '';

```suggestion
```
