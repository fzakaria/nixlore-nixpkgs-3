From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 20:17:51 +0000
Message-ID: <600199.rc4906021920@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906021920
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213201751.7cOui2Eebwjhe1qjHbhrkWqKHGdNl9nBHyYiY_lRhbs@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  };
> +
> +  env = {
> +    FFTW_PATH = "${lib.getDev fftw'}";
> +    MPI_PATH = "${lib.getDev openmpi}";
> +    CC = "${openmpi}/bin/mpicc";
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;

```suggestion
```

[`checkPhaseThreadLimitHook`](https://github.com/NixOS/nixpkgs/blob/8a597f5ae61cb69aa166f77e585b96c1277723bb/pkgs/by-name/ch/checkPhaseThreadLimitHook/hook.sh) already sets `OMP_NUM_THREADS` and `NUMEXPR_NUM_THREADS`, which should suffice here if I'm not mistaken.
