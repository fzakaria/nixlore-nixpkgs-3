From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 09:21:36 +0000
Message-ID: <52379.rc242071992@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242061270@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242061270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242071992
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

I was just typing up exactly what you proposed here. :smile_cat: 
With this option, the build script of `tesseractWithData` will be a bit more complex, but we lose the slightly unelegant extra top-level attr. I think that's preferable.
I'll have breakfast and then implement it. Thanks for your very thoughtful feedback!
