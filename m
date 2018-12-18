From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Tue, 18 Dec 2018 11:05:15 +0000
Message-ID: <52379.rc242493826@nixpkgs.nixlore.dev>
In-Reply-To: <52379.rc242479675@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev> <52379.rc242479675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#discussion_r242493826
X-GitHub-Login: erikarvstedt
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

> I am not sure what is the value of k2pdf.tesseract_modded.tesseractBase

It will work exactly as expected and return the modified base.
