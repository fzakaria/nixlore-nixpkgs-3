From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 09:55:29 +0000
Message-ID: <52379.rc242470025@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242459226@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242459226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242470025
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
> @@ -73,7 +70,7 @@ let
>    });
>  
>    tesseract = (if enableLanguages == [] then tesseractBase else tesseractWithData) // {
> -    inherit languages tesseractBase;
> +    inherit tesseractBase tesseractLanguages tessdata;
>    };

We could also [do this](https://github.com/erikarvstedt/nixpkgs/commit/d5422f0f8ee44d4bfa9bb6eed6e79b40316d213c).
