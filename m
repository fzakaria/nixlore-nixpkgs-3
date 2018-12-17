From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 09:02:44 +0000
Message-ID: <52379.rc242066447@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242061270@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242061270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242066447
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19486,6 +19486,7 @@ in
>    termtosvg = callPackage ../tools/misc/termtosvg { };
>  
>    tesseract = callPackage ../applications/graphics/tesseract { };
> +  tesseractWithoutData = callPackage ../applications/graphics/tesseract { enableLanguages = false; };

1. I have no preference, I'll let you decide.
2. We need a top-level attr so that the no-languages drv is cached. Without it, we would incur a full compilation when `enableLanguages` is customized.
