From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Sat, 08 Sep 2018 20:31:49 +0000
Message-ID: <46368.rc216140079@nixpkgs.nixlore.dev>
In-Reply-To: <46368.rc216131862@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev> <46368.rc216131862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#discussion_r216140079
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ numpy imread pillow scipy ];
> +  checkInputs = [ nose ];
> +
> +  checkPhase= ''
> +    python setup.py test
> +  '';
> +
> +  disabled = stdenv.isi686; # Failing tests

I copied this from the original expression. I just built the expression from the `pkgsi686Linux` attr set and the package itself seems to build, but the tests fail, so instead we might want to build this against `i686`, but disable the check phase, right?
