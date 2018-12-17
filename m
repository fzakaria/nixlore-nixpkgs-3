From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 09:02:39 +0000
Message-ID: <52379.rc242066416@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242064352@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242064352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242066416
X-GitHub-Login: erikarvstedt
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

[Done.](https://github.com/NixOS/nixpkgs/pull/52379/commits/412a5b33213a9bc07498b43beca81a5ec01dc5e4)
