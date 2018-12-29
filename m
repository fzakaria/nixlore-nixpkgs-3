From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-design-icons: init at 3.2.89
Date: Sat, 29 Dec 2018 21:34:06 +0000
Message-ID: <52969.rc244511943@nixpkgs.nixlore.dev>
In-Reply-To: <52969.patch.f031085957f9@nixpkgs.nixlore.dev>
References: <52969@nixpkgs.nixlore.dev> <52969.patch.f031085957f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52969#discussion_r244511943
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-design-icons/default.nix b/pkgs/data/fonts/material-design-icons/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo   = "MaterialDesign-Webfont";
> +    rev    = "v${version}";
> +    sha256 = "1rxaiiij96kqncsrlkyp109m36v28cgxild7z04k4jh79fvmhjvn";
> +  };
> +
> +  buildCommand = ''
> +    mkdir -p $out/share/fonts/{eot,svg,truetype,woff,woff2}
> +    cp $src/fonts/*.eot $out/share/fonts/eot/

`$src/` is not necessary -- the source is unpacked in the current working directory.
