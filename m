From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 21:21:37 +0000
Message-ID: <600199.rc4906289010@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906289010
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213212137.vocarMoTHMyPPhRZ0vGK8q5SQk5uAo120Y6VTQZe5YU@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    numpy
> +    setuptools
> +    wheel
> +  ];
> +
> +  dependencies = [
> +    docopt
> +    # NOTE: Supposed to use h5py with parallel HDF5 (MPI), but nixpkgs' h5py uses serial HDF (no MPI), so distributed/multi-process file output may not work.

Technically we have h5py-mpi, but that should not be used in libraries, because we can only ever support a single variant of libraries without running into duplicate module name conflicts (e.g. when two different h5py variants would both be in the same Python dependency tree, the Python module names would clash).

(Just FYI, no change is needed here.)
