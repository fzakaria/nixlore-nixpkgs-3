From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tempora_lgc: use installFonts
Date: Mon, 28 Dec 2026 03:30:49 +0000
Message-ID: <608257.rc5070083033@nixpkgs.nixlore.dev>
In-Reply-To: <608257.patch.64e81ede77a8@nixpkgs.nixlore.dev>
References: <608257@nixpkgs.nixlore.dev> <608257.patch.64e81ede77a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608257#discussion_r5070083033
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228033049.puXC84drpQUU80rNmGIUX8yv34rTj_rzQqzCudhaNEY@z>

> diff --git a/pkgs/by-name/te/tempora_lgc/package.nix b/pkgs/by-name/te/tempora_lgc/package.nix
> @@ -22,17 +28,10 @@ let
> [...]
> -  inherit nativeBuildInputs;
> -  inherit srcs;
> -  installPhase = ''
> -    mkdir -p "$out/share/fonts/opentype/public"
> -    cp ${toString srcs} "$out/share/fonts/opentype/public"
> -  '';
> +
> +

Apparently, `nixfmt` doesn't allow double empty lines?
