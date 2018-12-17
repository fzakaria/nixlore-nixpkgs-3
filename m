From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 08:44:37 +0000
Message-ID: <52379.rc242061270@nixpkgs.nixlore.dev>
In-Reply-To: <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242061270
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19486,6 +19486,7 @@ in
>    termtosvg = callPackage ../tools/misc/termtosvg { };
>  
>    tesseract = callPackage ../applications/graphics/tesseract { };
> +  tesseractWithoutData = callPackage ../applications/graphics/tesseract { enableLanguages = false; };

1. Maybe just use `[]` for the no-languages case?

2. It is already available as both `tesseract.tesseractWithoutData` and (if you agree with point 1) `tesseract.override {enableLanguages = [];}`, does it need a top-level attribute or maybe just a top-level _comment_?

```
# you can pass `enableLanguages` to `tesseract` to install tessearct with fewer supported languages and save space,
# or even pass `enableLanguages = []` and then supply the language packs via environment.
```
