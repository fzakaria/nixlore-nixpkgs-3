From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Mon, 29 Apr 2019 15:11:21 +0000
Message-ID: <60422.rc279407159@nixpkgs.nixlore.dev>
In-Reply-To: <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r279407159
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree.nix b/pkgs/os-specific/linux/device-tree.nix
> @@ -0,0 +1,28 @@
> [...]
> +        outDtb=$out/$(realpath --relative-to "${base}" "$dtb")
> +        mkdir -p "$(dirname "$outDtb")"
> +        fdtoverlay -o "$outDtb" -i "$dtb" ${quotedDtbos};
> +      done
> +    '';
> +  });
> +
> +  raspberryPiDtbs = stdenvNoCC.mkDerivation {

Are you sure you want to put the raspberry pi overlays here? This package could grow a bit large if you start adding overlays for other boards.
