From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Sat, 08 Sep 2018 14:28:31 +0000
Message-ID: <46368.rc216131862@nixpkgs.nixlore.dev>
In-Reply-To: <46368.patch.ee897b64ffc8@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev> <46368.patch.ee897b64ffc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#discussion_r216131862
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

Are those the same tests that you disabled?
