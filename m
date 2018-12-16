From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 16:42:26 +0000
Message-ID: <52379.rc241987280@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc241987172@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc241987172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r241987280
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
> @@ -1,67 +1,91 @@
> [...]
>  , leptonica, libpng, libtiff, icu, pango, opencl-headers
>  # Supported list of languages or `null' for all available languages
>  , enableLanguages ? null
>  # if you want just a specific list of languages, optionally specify a hash
>  # to make tessdata a fixed output derivation.
>  , enableLanguagesHash ? (if enableLanguages == null # all languages
> -                         then "1h48xfzabhn0ldbx5ib67cp9607pr0zpblsy8z6fs4knn0zznfnw"
> +                         then "11bi1hj2ihqrgvi9cam8mi70p4spm3syljkpnbglf4s8jkpfn15a"

Your're right, it's never used.
If we switch to single lang derivations only, we can get rid of `enableLanguagesHash` completely. Otherwise, we should remove the unused default value. Edit: I've removed the default value in a fixup commit.
