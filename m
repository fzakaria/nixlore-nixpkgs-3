From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 15:07:59 +0000
Message-ID: <44276.rc206917919@nixpkgs.nixlore.dev>
In-Reply-To: <44276.rc206806287@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.rc206806287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r206917919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite_beacon/default.nix b/pkgs/development/python-modules/graphite_beacon/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "03bp4wyfn3xhcqyvs5hnk1n87m4smsmm1p7qp459m7j8hwpbq2ks";
> +  };
> +
> +  propagatedBuildInputs = [ tornado pyyaml funcparserlib ];
> +
> +  patchPhase = "> requirements.txt";

How about using
```
substituteInPlace requirements.txt "==" ">="
```
instead?
Also, this should be put into `postPatch`.
