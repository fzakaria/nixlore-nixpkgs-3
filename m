From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vfio: init module
Date: Sat, 10 Oct 2026 22:37:28 +0000
Message-ID: <570521.rc4239451653@nixpkgs.nixlore.dev>
In-Reply-To: <570521.patch.c9789d1cc261@nixpkgs.nixlore.dev>
References: <570521@nixpkgs.nixlore.dev> <570521.patch.c9789d1cc261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570521#discussion_r4239451653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010223728._54gCMuOkkg5X76gMJ2uq3toRxAHez94Hl1_Tq0Aj04@z>

> diff --git a/nixos/tests/vfio.nix b/nixos/tests/vfio.nix
> @@ -0,0 +1,76 @@
> [...]
> +      pciIDs = [ pciID ];
> +      hostDrivers = [ "fake_driver" ];
> +    };
> +  };
> +in
> +{
> +  name = "vfio";
> +  meta.maintainers = with pkgs.lib.maintainers; [ d-brasher ];

```suggestion
  meta.maintainers = with lib.maintainers; [ d-brasher ];
```
