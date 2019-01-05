From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 00:29:26 +0000
Message-ID: <53422.rc245455860@nixpkgs.nixlore.dev>
In-Reply-To: <53422@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245455860
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  checkPhase = ''
> +    export PYTHONPATH=$out/${pythonPackages.python.sitePackages}:$PYTHONPATH
> +    HOME=$(mktemp -d) ${pythonPackages.python.interpreter} setup.py test
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Python bindings for the snappy google library";

We're missing `homepage`.
