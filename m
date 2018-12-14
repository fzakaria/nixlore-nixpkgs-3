From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pagmo2, pythonPackages.pygmo fixes
Date: Fri, 14 Dec 2018 18:17:42 +0000
Message-ID: <51959.rc241844647@nixpkgs.nixlore.dev>
In-Reply-To: <51959.patch.19d077a157ca@nixpkgs.nixlore.dev>
References: <51959@nixpkgs.nixlore.dev> <51959.patch.19d077a157ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51959#discussion_r241844647
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmo/default.nix b/pkgs/development/python-modules/pygmo/default.nix
> @@ -11,38 +11,44 @@
> [...]
> +
> +  pagmo2WithPython = pagmo2.overrideAttrs (oldAttrs: {
> +    cmakeFlags = oldAttrs.cmakeFlags ++ [
> +      "-DPAGMO_BUILD_PYGMO=yes"
> +      "-DPAGMO_BUILD_PAGMO=no"
> +      "-DPagmo_DIR=${pagmo2}"
> +    ];
> +    buildInputs = [ cmake eigen nlopt ipopt boost pagmo2 ] ++ propagatedBuildInputs;

`cmake` belongs to nativeBuildInputs.
