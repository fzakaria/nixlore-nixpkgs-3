From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Mon, 17 Apr 2017 21:44:30 +0000
Message-ID: <24964.rc111829039@nixpkgs.nixlore.dev>
In-Reply-To: <24964.rc111821174@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev> <24964.rc111821174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#discussion_r111829039
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -33,117 +33,155 @@
> [...]
> -        [ "closure" config.system.build.toplevel ];
> -      inherit postVM;
> +    { preVM = prepareImage;
> +      buildInputs = with pkgs; [ utillinux e2fsprogs ];
> +      exportReferencesGraph = [ "closure" metaClosure ];
> +      postVM = ''
> +        ${if format == "raw" then ''
> +          mv $diskImage $out/nixos.img

I also tested that `novaImage` works fine, which seems to be the only other thing that uses `make-disk-image.nix`. An upcoming PR will consolidate all the other image builders (GCE, Azure, etc.) to use this script (making adjustments here to accommodate variations)
