From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 10:15:54 +0000
Message-ID: <52021.rc241704558@nixpkgs.nixlore.dev>
In-Reply-To: <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241704558
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sed -i "s%home += \"fltrator/\"%home = \"$out/fltrator/\"%" src/fltrator.cxx
> +    sed -i "s%home += \"fltrator/\"%home = \"$out/fltrator/\"%" src/fltrator-landscape.cxx
> +    ./configure
> +    '';
> +
> +  buildPhase = ''
> +    make HOME=$out RSC_PATH=$out/fltrator
> +    '';

Indent these ending quotes at the same level as installPhase (ie. delete two spaces)
