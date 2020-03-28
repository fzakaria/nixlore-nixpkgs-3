From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: expand capabilities
Date: Sat, 28 Mar 2020 03:23:53 +0000
Message-ID: <83174.rc399612814@nixpkgs.nixlore.dev>
In-Reply-To: <83174.rc399296194@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev> <83174.rc399296194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174#discussion_r399612814
X-GitHub-Login: eadwu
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

Done.
