From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 11:59:22 +0000
Message-ID: <52379.rc242509445@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242507064@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242507064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242509445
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
> +  inherit (import ../applications/graphics/tesseract pkgs)

Like so? https://github.com/erikarvstedt/nixpkgs/commit/d7f298d4526bafd50149be668ffd89b0e21e32c7
