From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Tue, 03 Dec 2019 05:31:38 +0000
Message-ID: <74893.rc352990847@nixpkgs.nixlore.dev>
In-Reply-To: <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r352990847
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,56 @@
> +/*
> +  This library can optionally use the MKL package. This is disabled by default
> +  since it has a proprietary license; to enable it, add the following config
> +  variable in an overlay:
> +
> +  self: super: {
> +    mklSupport = true;
> +  }

I have tested that:

1. By default, it builds without MKL, and works even if you have disallowed all unfree packages
2. This overlay enables MKL, which fails up-front if unfree packages are disabled (as expected)
3. With this overlay and unfree packages enabled, everything works with MKL as expected:

```
λ brh nixpkgs →  nix-build -A dnnl
...
-- Intel(R) MKL: include /nix/store/km760fljn77c4d8wkdxchf3j21zgdlmw-mkl-2019.5.281/include
-- Intel(R) MKL: lib /nix/store/km760fljn77c4d8wkdxchf3j21zgdlmw-mkl-2019.5.281/lib/libmkl_rt.so
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Configuring done
...
```
```
