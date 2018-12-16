From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Sun, 16 Dec 2018 20:59:37 +0000
Message-ID: <52379.rc241995780@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc241987246@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc241987246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r241995780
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

Ah, my doubts were confirmed: Caching the 'all languages' tessdata with a fixed output drv that links all lang drvs into a single folder is not possible. That's because nix always fully evaluates all derivation attributes, even for fixed output drvs. So all lang drvs that are passed to the builder will still be evaluated.

We have the following options now:
1. Accept the slightly worse perf.
2. Cache 'all languages' with a drv that fetches the whole tessdata repo, like before. But langs are stored twice this way. (Hydra doesn't seem to use `nix-store --optimise`).
3. As proposed by you, restrict default langs for `nixpkgs.tesseract` to a smaller subset. But this breaks backwards compability. Previously, the full tessdata has always been included .
