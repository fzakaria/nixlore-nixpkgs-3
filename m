From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-disk-image: add compressed option to compress qcow2 images
Date: Mon, 13 Nov 2017 00:17:04 +0000
Message-ID: <31535.rc150430301@nixpkgs.nixlore.dev>
In-Reply-To: <31535.rc150417083@nixpkgs.nixlore.dev>
References: <31535@nixpkgs.nixlore.dev> <31535.rc150417083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31535#discussion_r150430301
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -45,7 +49,9 @@ let
>      raw   = "img";
>    };
>  
> -  nixpkgs = lib.cleanSource pkgs.path;
> +  compress = optionalString compressed (assert format == "qcow2"; "-c");

I quite like the `qcow2-compressed` version myself. Thanks!
