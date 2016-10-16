From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add C++ compiler support for distutils
Date: Sun, 16 Oct 2016 16:15:06 +0000
Message-ID: <19585.rc83554310@nixpkgs.nixlore.dev>
In-Reply-To: <19585.patch.e4574a54d4f7@nixpkgs.nixlore.dev>
References: <19585@nixpkgs.nixlore.dev> <19585.patch.e4574a54d4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19585#discussion_r83554310
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4146,9 +4146,16 @@ in {
>      # For testing
>      nativeBuildInputs = with self; [ numpy pkgs.ncurses ];
>  
> +    # cython's testsuite requires npy_isinf to return sign of the infinity, but
> +    # a C99 conformant is only required to return a non zero value
> +    patches = [ ../development/python-modules/cython_test.patch ];

has this patch/issue been reported upstream (cython)?
