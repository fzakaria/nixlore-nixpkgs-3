From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Sun, 09 Sep 2018 20:49:31 +0000
Message-ID: <46368.rc216169726@nixpkgs.nixlore.dev>
In-Reply-To: <46368.rc216131862@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev> <46368.rc216131862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#discussion_r216169726
X-GitHub-Login: timokau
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

Well if there are additional "real" test failures, its probably best to leave it as it is now. I just thought it may be worth checking if those tests that failed where the same you disabled for 64 bit.
