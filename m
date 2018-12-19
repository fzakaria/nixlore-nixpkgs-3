From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Wed, 19 Dec 2018 13:45:02 +0000
Message-ID: <52379.rc242920349@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242920065@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242920065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242920349
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19485,8 +19485,9 @@ in
>  
>    termtosvg = callPackage ../tools/misc/termtosvg { };
>  
> -  tesseract = callPackage ../applications/graphics/tesseract { };
> -  tesseract_4 = lowPrio (callPackage ../applications/graphics/tesseract/4.x.nix { });
> +  inherit (callPackage ../applications/graphics/tesseract {})
> +    tesseract
> +    tesseract_4;

weirdly, my grep missed that.
