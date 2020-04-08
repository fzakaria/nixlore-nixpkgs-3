From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: init at 4.5.0
Date: Wed, 08 Apr 2020 16:04:46 +0000
Message-ID: <84730.rc405638848@nixpkgs.nixlore.dev>
In-Reply-To: <84730.patch.0ffeccd89fd1@nixpkgs.nixlore.dev>
References: <84730@nixpkgs.nixlore.dev> <84730.patch.0ffeccd89fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84730#discussion_r405638848
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ autoconf mlton ];
> +
> +  enableParallelBuilding = true;
> +
> +  configurePhase = ''
> +    ./autobuild
> +    ./configure --prefix=$out

configureFlags
