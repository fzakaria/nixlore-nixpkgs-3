From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 08:55:28 +0000
Message-ID: <52379.rc242064352@nixpkgs.nixlore.dev>
In-Reply-To: <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242064352
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
> @@ -1,67 +1,82 @@
> [...]
> -    platforms = with stdenv.lib.platforms; linux ++ darwin;
> +    passthru = { inherit languages; };
> +
> +    meta = {
> +      description = "OCR engine";
> +      homepage = https://github.com/tesseract-ocr/tesseract;
> +      license = stdenv.lib.licenses.asl20;
> +      maintainers = with stdenv.lib.maintainers; [viric];

You might want to add yourself as a maintainer.
