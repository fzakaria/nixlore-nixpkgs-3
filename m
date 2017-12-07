From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 07 Dec 2017 19:34:56 +0000
Message-ID: <32416.rc155619126@nixpkgs.nixlore.dev>
In-Reply-To: <32416.rc155577536@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.rc155577536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r155619126
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pymc3";
> +  version = "3.2";
> +
> +  propagatedBuildInputs = [
> +    Theano
> +    gfortran

Definitely not needed. I found some existing nix expression where they were listed and did not think about it honestly.
