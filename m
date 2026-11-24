From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ds4: init at 0-unstable-2026-09-16
Date: Tue, 24 Nov 2026 17:23:26 +0000
Message-ID: <565378.rc4683880325@nixpkgs.nixlore.dev>
In-Reply-To: <565378.rc4115619091@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.rc4115619091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4683880325
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124172326.6JvtM-ZvEHdR9GdpA2Ww9YvTWiZjXWHuTDzaKY6fd3k@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    .${backend};
> +
> +  backendMakeFlagsArray =
> +    {
> +      cpu = [ ];
> +      rocm = [
> +        "ROCM_CFLAGS=-O3 -ffast-math -g -fno-finite-math-only -pthread -D__HIP_PLATFORM_AMD__ -Wno-unused-command-line-argument --offload-arch=${resolvedRocmArch} ${rocmIncludeFlags}"
> +        "ROCM_LDLIBS=-lm -pthread ${rocmLinkFlags} -lhipblas -lhipblaslt -lrocblas"

ROCM_CFLAGS and ROCM_LDLIBS come from the upstream ds4 [Makefile](https://github.com/antirez/ds4/blob/8db1d1d155cb0400a86a86b9c62d0defb3a6148b/Makefile#L62-L63).

added a comment in the code to document it.
