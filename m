From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 19:52:05 +0000
Message-ID: <52379.rc241993461@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc241987246@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc241987246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r241993461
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

Alright, sorry if I wasn't perfectly clear about that.
I've added a [commit](https://github.com/NixOS/nixpkgs/pull/52379/commits/51af0271b0f19cca9824ef64207cf8233c846971) that implements separate lang drvs.
The evaluation time of `nixpkgs.tesseract` (which includes all languages) is increased by 6.8% (361ms vs 338ms, via [hyperfine](https://github.com/sharkdp/hyperfine)) but I think the added flexibility and simplicity is worth the little extra eval time. What do you think?
