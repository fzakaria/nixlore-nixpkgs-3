From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 14:18:39 +0000
Message-ID: <44276.rc206897589@nixpkgs.nixlore.dev>
In-Reply-To: <44276.rc206806287@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.rc206806287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r206897589
X-GitHub-Login: basvandijk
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

This was in the [original package](https://github.com/NixOS/nixpkgs/pull/44276/files#diff-2afbba83e1b14f9e0c304c769831a0e2L15670) and without it the build fails at the dependency checking phase. I do feel a bit uneasy about just ignoring dependency version ranges.
