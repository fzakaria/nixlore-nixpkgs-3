From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 11:49:38 +0000
Message-ID: <52379.rc242506688@nixpkgs.nixlore.dev>
In-Reply-To: <52379.patch.aaaed1307765@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.patch.aaaed1307765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242506688
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract4.nix b/pkgs/applications/graphics/tesseract/tesseract4.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ leptonica libpng libtiff icu pango opencl-headers ];
> +
> +  meta = {
> +    description = "OCR engine";
> +    homepage = https://github.com/tesseract-ocr/tesseract;
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = with stdenv.lib.maintainers; [viric];
> +    platforms = with stdenv.lib.platforms; linux;

If tesseract builds don't timeout on ofborg, maybe try darwin here, too?
