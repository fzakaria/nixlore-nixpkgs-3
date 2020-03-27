From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: expand capabilities
Date: Fri, 27 Mar 2020 15:04:14 +0000
Message-ID: <83174.rc399330948@nixpkgs.nixlore.dev>
In-Reply-To: <83174.rc399307321@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev> <83174.rc399307321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174#discussion_r399330948
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -1,26 +1,50 @@
> [...]
> +      ./install.sh ${lib.concatStringsSep " " fonts}
> +
> +      find $out/share/fonts -name '*.otf' -exec mv "{}" $out/share/fonts/opentype \;
> +    ''}
>    '';
>  
> -  meta = with stdenv.lib; {
> +  dontPatchShebangs = true;

I'm not sure, it was in the original expression so I just left it, I assume it had to do with the `install.sh` but it isn't installed so it shouldn't be needed.
