From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pygal: fix build
Date: Sat, 12 Jan 2019 10:54:38 +0000
Message-ID: <53833.rc247309487@nixpkgs.nixlore.dev>
In-Reply-To: <53833.patch.c0eb99fca625@nixpkgs.nixlore.dev>
References: <53833@nixpkgs.nixlore.dev> <53833.patch.c0eb99fca625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53833#discussion_r247309487
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
> @@ -22,7 +23,19 @@ buildPythonPackage rec {
> [...]
>  
> -  buildInputs = [ flask pyquery pytest ];
> +  buildInputs = [
> +    flask
> +    pyquery
> +
> +    # Should be a check input, but upstream lists it under "setup_requires".
> +    # https://github.com/Kozea/pygal/issues/430

Should probably just do like https://github.com/NixOS/nixpkgs/blob/1b1ea35f74be12102f81eea9b72ccdb47bbb83ff/pkgs/development/python-modules/pyrsistent/default.nix#L24

Though I probably should have upstreamed that one.
