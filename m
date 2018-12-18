From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 07:49:47 +0000
Message-ID: <52379.rc242433647@nixpkgs.nixlore.dev>
In-Reply-To: <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242433647
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
> @@ -1,67 +1,83 @@
> [...]
> -    sha256 = "11wrpcfl118wxsv2c3w2scznwb48c4547qml42s2bpdz079g8y30";
> -  };
> +  tesseractWithData = tesseractBase.overrideAttrs (_: {
> +    inherit tesseractBase;
>  
> -  enableParallelBuilding = true;
> +    # tessdata can be a list of files or a directory containing files
> +    inherit tessdata;

How does this work without adding `tesseractBase` and `tessdata` to `passthru`?
