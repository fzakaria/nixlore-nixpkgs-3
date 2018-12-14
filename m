From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 11:28:17 +0000
Message-ID: <52021.rc241724498@nixpkgs.nixlore.dev>
In-Reply-To: <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241724498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    --replace 'home += "fltrator/"' "home = \"$out/fltrator/\""
> +  substituteInPlace src/fltrator-landscape.cxx\
> +    --replace 'home += "fltrator/"' "home = \"$out/fltrator/\""
> +  ./configure
> +  '';
> +
> +  buildPhase = ''
> +  make HOME=$out RSC_PATH=$out/fltrator

Same here, rely on `makeFlags`
