From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Mon, 17 Apr 2017 21:02:21 +0000
Message-ID: <24964.rc111821174@nixpkgs.nixlore.dev>
In-Reply-To: <24964.patch.f1708a9d7d79@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev> <24964.patch.f1708a9d7d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#discussion_r111821174
X-GitHub-Login: layus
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

This breaks nixos/modules/virtualisation/virtualbox-image.nix which relies on $diskImage being set.
The former code had `diskImage=$out/nixos.${if format == "qcow2" then "qcow2" else "img"}` in PreVM, which makes much sense.
