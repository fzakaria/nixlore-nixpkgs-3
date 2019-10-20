From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Sun, 20 Oct 2019 02:48:02 +0000
Message-ID: <68014.rc336760974@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc336727915@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc336727915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r336760974
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  patches = [ (substituteAll {
> +    src = ./bash-to-sh.patch;
> +    inherit bash;
> +  }) ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = lib.optional (mkl != null) mkl;

DNNL can be used outside of a Python context, so I'm afraid that won't work in all circumstances (this doesn't depend on numpy).

One can either rely on MKL being allowed in the unfree list (which allows this to work in both mkl and non-mkl situations), as is done here, or it could be enabled by a dedicated flag and require downstream libraries to opt-in.

It would be nice if Nix had a base environment configuration for these numerics, since generally you want consistent libraries across the whole of the stack rather approaching these on a per-library basis.
