From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 10:22:37 +0000
Message-ID: <52379.rc242479675@nixpkgs.nixlore.dev>
In-Reply-To: <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.patch.0289f4adf032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242479675
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
> @@ -1,67 +1,80 @@
> [...]
> +        for lang in $tessdata; do
> +          ln -s $lang $out/share/tessdata/''${lang#/nix/store*-}
> +        done
> +      fi
> +    '';
> +  });
> +
> +  tesseract = (if enableLanguages == [] then tesseractBase else tesseractWithData) // passthru;

I guess we cannot have `overrideAttrs` change both the build-time variable and passthru entry by a single assignment… Normal `callPackage`-based `override` should work fine with this, though.
