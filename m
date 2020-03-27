From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: expand capabilities
Date: Fri, 27 Mar 2020 14:16:58 +0000
Message-ID: <83174.rc399296194@nixpkgs.nixlore.dev>
In-Reply-To: <83174.patch.c2d0e30e8c67@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev> <83174.patch.c2d0e30e8c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174#discussion_r399296194
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -1,26 +1,50 @@
> [...]
> +      find ${drv.out}/share/fonts -name '*.ttf' \
> +        -exec $ffPatcher --outputdir $out/share/fonts/truetype --extension ttf "{}" \;
> +    '') patchFontDrvs}
> +
> +    ${lib.optionalString (fonts != null) ''
> +      ./install.sh ${lib.concatStringsSep " " fonts}
> +
> +      find $out/share/fonts -name '*.otf' -exec mv "{}" $out/share/fonts/opentype \;

Is it not possible to do `install -D *.otf -t $out/share/fonts/opentype`?
This would also shave off the `mkdir -p`
