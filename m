From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Sat, 10 Feb 2018 08:10:15 +0000
Message-ID: <34761.rc167392588@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.4422a70922b2@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.4422a70922b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167392588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = version;
> +    sha256 = "1kp2iyx20lpc9dv4qg5fgwf83a1wx6f7hj1ldqyncg0kn9xcrhbg";
> +  };
> +
> +  # Required for tests only
> +  checkInputs = [ mock ];
> +
> +  checkPhase = "python -m unittest discover -s tests";

`${python.interpreter}` instead of `python`
