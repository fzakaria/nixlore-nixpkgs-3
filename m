From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: init at 4.5.0
Date: Mon, 22 Jun 2020 18:29:42 +0000
Message-ID: <84730.rc443749217@nixpkgs.nixlore.dev>
In-Reply-To: <84730.rc443568900@nixpkgs.nixlore.dev>
References: <84730@nixpkgs.nixlore.dev> <84730.rc443568900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84730#discussion_r443749217
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlkit/default.nix b/pkgs/development/compilers/mlkit/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook mlton ];
> +
> +  enableParallelBuilding = true;
> +
> +  buildPhase = ''
> +    make mlkit
> +    make mlkit_libs
> +  '';

Works fine here when I disable the parallel build. The makefile probably doesn't support proper parallel builds. The reason it works with the `buildPhase` that you have is that it does not pass the `-j` flag to `make` and thus does not perform a parallel build.
