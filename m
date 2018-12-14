From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 10:16:59 +0000
Message-ID: <52021.rc241704879@nixpkgs.nixlore.dev>
In-Reply-To: <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241704879
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  unpackPhase = ''
> +    unzip $src
> +    '';
> +
> +  configurePhase = ''
> +    cd fltrator*
> +    sed -i "s%home += \"fltrator/\"%home = \"$out/fltrator/\"%" src/fltrator.cxx
> +    sed -i "s%home += \"fltrator/\"%home = \"$out/fltrator/\"%" src/fltrator-landscape.cxx

`substituteInPlace` might be slightly more ergonomic here: https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions

Also, this does not make it try and write to `$out` at runtime, right?
