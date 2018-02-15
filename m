From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil: init at 1.3.0
Date: Thu, 15 Feb 2018 10:38:03 +0000
Message-ID: <34600.rc168436895@nixpkgs.nixlore.dev>
In-Reply-To: <34600.patch.cd867e9acabb@nixpkgs.nixlore.dev>
References: <34600@nixpkgs.nixlore.dev> <34600.patch.cd867e9acabb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34600#discussion_r168436895
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sil/default.nix b/pkgs/games/sil/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchzip, ncurses, libX11, libXaw, libXt, libXext, libXmu, makeWrapper, writeScript, ... }:
> +let 
> +  setup = writeScript "setup" ''
> +    mkdir -p "$ANGBAND_PATH"
> +    # Copy all the data files into place
> +    cp -ar $1/* "$ANGBAND_PATH"
> +    # The copied files are not writable, make them so
> +    chmod +w -R "$ANGBAND_PATH"

The code should be make sure HOME is set. Otherwise it will attempt to create /.sil
