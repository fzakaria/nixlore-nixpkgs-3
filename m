From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil: init at 1.3.0
Date: Tue, 27 Feb 2018 22:35:24 +0000
Message-ID: <34600.rc171090163@nixpkgs.nixlore.dev>
In-Reply-To: <34600.rc168436895@nixpkgs.nixlore.dev>
References: <34600@nixpkgs.nixlore.dev> <34600.rc168436895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34600#discussion_r171090163
X-GitHub-Login: michaelpj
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

Could do a symlink, but I'm not totally sure exactly where it ends up wanting to write. It does some odd thing with writing `.raw` files next to the data files, and I got tired of poking around in the source to try and figure out how to make it do it somewhere else.

I've fixed it to check `$HOME`. Also, if you have a better suggestion for how to setup the wrapper script I'd be interested - this feels a bit clumsy but I couldn't think of a simpler way.
