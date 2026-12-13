From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 20:32:49 +0000
Message-ID: <600199.rc4906081713@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906081713
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213203249.Gx2VDhk8k4zO0A9mxfAlv3hVebLL62Ah9NJGVUxv3OI@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  pytest,
> +  pytest-benchmark,
> +  pytest-cov,
> +  pytest-xdist,
> +}:
> +
> +let
> +  fftw' = fftw.override { enableMpi = true; };

You could also use `fftwMpi` directly here instead of overriding manually, but either approach is fine.
