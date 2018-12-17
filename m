From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 09:15:31 +0000
Message-ID: <52379.rc242070185@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242061270@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242061270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242070185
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

I think `[]` reduces the number of types (list or null seems to be a reasonable union type, list of null or false boolean should provide some value). So I would slightly prefer `[]`

Given the size of the compiled part (less than a single language model), maybe symlink the files from there and only copy the files that need to be edited to replace the path? I think `sed` can even break symlinks automatically in the inplace mode. Then the binary build becomes a dependency of the toplevel attribute.

(I am not sure if Hydra actually keeps the build depepndencies — then the entire point is moot — but even if not, not a large problem)
