From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-disk-image: add compressed option to compress qcow2 images
Date: Sun, 12 Nov 2017 18:36:17 +0000
Message-ID: <31535.rc150418816@nixpkgs.nixlore.dev>
In-Reply-To: <31535.rc150417083@nixpkgs.nixlore.dev>
References: <31535@nixpkgs.nixlore.dev> <31535.rc150417083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31535#discussion_r150418816
X-GitHub-Login: orivej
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

This makes the naming difficult: we shouldn't rename `format` parameter as it is a part of the API, and there is no better name for the actual format as understood by `qemu-img`. Is this better: https://github.com/NixOS/nixpkgs/pull/31535/commits/27f5cc959bd3beb93352f65c0ce0d4f7aa4f63f8?
