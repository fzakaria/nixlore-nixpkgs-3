From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnxlink: init at 2026.9.0, with its python dependencies
Date: Tue, 06 Oct 2026 07:36:43 +0000
Message-ID: <570735.rc4192714554@nixpkgs.nixlore.dev>
In-Reply-To: <570735.r5425218489@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev> <570735.r5425218489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735#discussion_r4192714554
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006073643.YaVnyD0YkNyClGYesnb4_Z5O_UsYskS0mT_zOnRVFoY@z>

> diff --git a/pkgs/development/python-modules/pyamdgpuinfo/default.nix b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    hash = "sha256-44mYHwC/Qv3kEjOViiHGKIhTpGx9/nsGKyq+BUz7HXs=";
> +  };
> +
> +  # The Cython extension is compiled against libdrm's amdgpu headers, which upstream looks for at the
> +  # Debian/Arch location.
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail 'include_dirs=["/usr/include/libdrm"]' 'include_dirs=["${libdrm.dev}/include/libdrm"]'

```suggestion
      --replace-fail \
        'include_dirs=["/usr/include/libdrm"]' \
        'include_dirs=["${libdrm.dev}/include/libdrm"]'
```
Turbo-nit
