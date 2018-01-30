From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beegfs: add beeond, enable RDMA
Date: Tue, 30 Jan 2018 09:23:10 +0000
Message-ID: <34408.rc164681257@nixpkgs.nixlore.dev>
In-Reply-To: <34408.patch.043dece5b7de@nixpkgs.nixlore.dev>
References: <34408@nixpkgs.nixlore.dev> <34408.patch.043dece5b7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34408#discussion_r164681257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/beegfs/default.nix b/pkgs/os-specific/linux/beegfs/default.nix
> @@ -30,21 +33,41 @@ in stdenv.mkDerivation rec {
> [...]
> +    xfsprogs
> +    zlib
> +    openssl
> +    sqlite
> +    jre
> +    rdma-core
> +    openssh
> +    gfortran ];

I would expect `gfortran` also to belong to `nativeBuildInputs`.
