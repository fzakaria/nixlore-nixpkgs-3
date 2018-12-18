From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 09:09:50 +0000
Message-ID: <52379.rc242454536@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242433647@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242433647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242454536
X-GitHub-Login: erikarvstedt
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

`tesseractBase` is [passed thru](https://github.com/NixOS/nixpkgs/blob/c67bb4ac9c18602ae19913136cae9c8824891dd0/pkgs/applications/graphics/tesseract/default.nix#L79), but via `drv // {…}`.

You're right, `tessdata` modified via `overrideAttrs` gets lost after another `override`. In an earlier draft, `tessdata` was a main package function arg, but I deemed this style too unconventional. I've now restored that patch as it minimizes user errors. 

`tessdata` and `tesseractBase` are now still [attrs of](https://github.com/NixOS/nixpkgs/blob/c36837a80070002f1c286369be7fe794bd2904d0/pkgs/applications/graphics/tesseract/default.nix#L46) `tesseractWithData`, but purely for the nix to builder env variable conversion.
