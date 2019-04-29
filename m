From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Mon, 29 Apr 2019 15:13:04 +0000
Message-ID: <60422.rc279407910@nixpkgs.nixlore.dev>
In-Reply-To: <60422.rc279407159@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.rc279407159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r279407910
X-GitHub-Login: kwohlfahrt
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

Nope, I'm not at all sure. Where would you suggest they go?
