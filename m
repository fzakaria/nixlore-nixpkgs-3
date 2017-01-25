From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Aarch64 (ARM64) support
Date: Wed, 25 Jan 2017 10:32:42 +0000
Message-ID: <22117.rc97750291@nixpkgs.nixlore.dev>
In-Reply-To: <22117.patch.32643dc07db9@nixpkgs.nixlore.dev>
References: <22117@nixpkgs.nixlore.dev> <22117.patch.32643dc07db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22117#discussion_r97750291
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix b/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ../../profiles/installation-device.nix
> +    ./sd-image.nix
> +  ];
> +
> +  assertions = lib.singleton {
> +    assertion = pkgs.stdenv.system == "aarch64-linux";
> +    message = "sd-image-aarch64.nix can be only built natively on Aarch64 / ARM64; " +
> +      "it cannot be cross compiled";

It would be nice to have some instructions somewhere (here, or in the manual) for how to go about creating an image.
