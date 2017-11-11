From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anura: init at 20171110
Date: Sat, 11 Nov 2017 15:23:32 +0000
Message-ID: <31511.rc150385826@nixpkgs.nixlore.dev>
In-Reply-To: <31511.patch.1d668594c37e@nixpkgs.nixlore.dev>
References: <31511@nixpkgs.nixlore.dev> <31511.patch.1d668594c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31511#discussion_r150385826
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anura/default.nix b/pkgs/games/anura/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "20171110";
> +
> +  nativeBuildInputs = [  pkgconfig icu.dev which ];
> +  buildInputs = [ boost SDL2.dev SDL2_image SDL2_mixer SDL2_ttf glew cairo ];
> +
> +  installPhase = ''
> +      mkdir -p $out/bin
> +      install -p anura $out/bin/anura

Nitpick: `install -Dt $out/bin anura` instead of both lines.
