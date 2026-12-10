From: "Bailey-Moir" <Bailey-Moir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 20:13:09 +0000
Message-ID: <600199.rc4878558223@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4878558223
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210201309.aMvbPYoNcps7rl7Vh-gsRF8cq0cJL6g7DFUiU-Q6b84@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;
> +  };
> +
> +  buildInputs = [
> +    openmpi
> +    fftw'
> +  ];

Why, and would I still keep the originals in buildInputs? My understanding is that `buildInputs` is for non-python build-time deps and `dependencies` is specifically for python runtime deps.

https://ryantm.github.io/nixpkgs/languages-frameworks/python/#handling-dependencies
This documentation has a bullet-point list to define the broad differences. In all three examples, specifically the last, it uses a very similar breakdown of buildInputs, dependencies, and build-system.
