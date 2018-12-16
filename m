From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 16:52:51 +0000
Message-ID: <52379.rc241987720@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc241987246@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc241987246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r241987720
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

Yes. If we just need a single exotic language, like `cym`, all other languages (1.2 GB) are needlessly kept in the store.
The old behaviour was also to copy the files. 
Edit: Note that we can get rid of this `if`-branch when we switch to individual lang derivations.
