From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: init at 4.5.0
Date: Mon, 22 Jun 2020 16:06:55 +0000
Message-ID: <84730.rc443669613@nixpkgs.nixlore.dev>
In-Reply-To: <84730.rc443568900@nixpkgs.nixlore.dev>
References: <84730@nixpkgs.nixlore.dev> <84730.rc443568900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84730#discussion_r443669613
X-GitHub-Login: athas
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

That produces build errors, likely for the same reason `makeFlags` doesn't work (bad dependencies in the upstream Makefile).
