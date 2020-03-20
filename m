From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable nvidia-optical-flow-sdk when building opencv4 with cuda
Date: Fri, 20 Mar 2020 22:55:45 +0000
Message-ID: <81922.rc395923801@nixpkgs.nixlore.dev>
In-Reply-To: <81922.patch.dc1a15e7bd74@nixpkgs.nixlore.dev>
References: <81922@nixpkgs.nixlore.dev> <81922.patch.dc1a15e7bd74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81922#discussion_r395923801
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -213,7 +214,7 @@ stdenv.mkDerivation {
>      # tesseract & leptonica.
>      ++ lib.optionals enableTesseract [ tesseract leptonica ]
>      ++ lib.optional enableTbb tbb
> -    ++ lib.optional enableCuda cudatoolkit
> +    ++ lib.optionals enableCuda [cudatoolkit nvidia-optical-flow-sdk]

```suggestion
    ++ lib.optionals enableCuda [ cudatoolkit nvidia-optical-flow-sdk ]
```
