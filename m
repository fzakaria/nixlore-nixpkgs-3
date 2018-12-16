From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 17:10:36 +0000
Message-ID: <52379.rc241988189@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc241987246@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc241987246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r241988189
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
> @@ -1,67 +1,91 @@
> [...]
> +      else
> +        # Copy the selected languages from languages.all
> +        stdenv.mkDerivation ({
> +          name = "tessdata";
> +          buildCommand = ''
> +            mkdir $out
> +            cd ${languages.all}
> +            cp ${stdenv.lib.concatMapStringsSep " " (x: x + ".traineddata") enableLanguages} $out

Note, again, that this can be greatly simplified if we switch to seperate drvs for all langs. :smiley_cat:
