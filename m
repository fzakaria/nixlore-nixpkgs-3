From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 11:50:54 +0000
Message-ID: <52379.rc242507064@nixpkgs.nixlore.dev>
In-Reply-To: <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242507064
X-GitHub-Login: 7c6f434c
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

I would prefer to pass `callPackage` from the top scope, not `pkgs`.
