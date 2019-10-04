From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Fri, 04 Oct 2019 22:01:47 +0000
Message-ID: <70372.rc331700776@nixpkgs.nixlore.dev>
In-Reply-To: <70372.patch.d4c7ab3d85bc@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.patch.d4c7ab3d85bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331700776
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    # We can't use patchShebangs because it will use bare bones $python/bin/python
> +    # and we need a python environment with pyyaml
> +    wrapProgram $out/bin/gaiafusion --prefix PYTHONPATH : $out/${python.sitePackages}:${pythonEnv}/${python.sitePackages}
> +  '' else "");
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/MTG/gaia";
> +    description = "C++ library with python bindings which implements similarity measures and classiﬁcations on the results of audio analysis, and generates classiﬁcation models that Essentia can use to compute high-level description of music";

This should only be a a [short description](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes), so I'd suggest something like this (from the upstream [debian/control](https://github.com/MTG/gaia/blob/95f4851d051ed5ef59d668796fb92319393a63dc/debian/control#L11) file):

```suggestion
    description = "General library to work with points in a semimetric space";
```
