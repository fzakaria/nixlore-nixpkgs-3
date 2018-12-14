From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 11:18:26 +0000
Message-ID: <52021.rc241722207@nixpkgs.nixlore.dev>
In-Reply-To: <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.patch.5eb428e355b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241722207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "125aqq1sfrm0c9cm6gyylwdmc8xrb0rjf563xvw7q28sdbl6ayp7";
> +  };
> +
> +
> +  buildInputs = [ fltk unzip which libjpeg ];
> +
> +  unpackPhase = ''
> +  unzip $src

You should not need this. Generic builder combined with unzip will do that for you https://github.com/NixOS/nixpkgs/blob/daf6e558013bdc0068e1fbdbe8d1dcfbed2d7cff/pkgs/stdenv/generic/setup.sh#L873
