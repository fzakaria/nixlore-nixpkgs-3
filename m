From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 07 Dec 2017 18:31:25 +0000
Message-ID: <32416.rc155603125@nixpkgs.nixlore.dev>
In-Reply-To: <32416.rc155577206@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.rc155577206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r155603125
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [ nose ];
> +  checkPhase = "nosetests -v";
> +
> +  propagatedBuildInputs = [
> +    six
> +    numpy
> +  ] ++ lib.optional (!isNull scipy) [ scipy ];

Why? It's an optional dependency to patsy allowing for some optional features.
