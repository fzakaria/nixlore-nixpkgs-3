From: "lambda-11235" <lambda-11235@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sat, 04 May 2019 23:34:49 +0000
Message-ID: <60952.rc280998490@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc280998428@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc280998428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r280998490
X-GitHub-Login: lambda-11235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ];
> +
> +  sourceRoot = "base";
> +
> +  makeFlags = [ "-C src/" "prefix=$(out)" ];
> +
> +  patchPhase = ''
> +    # -ffast-math  triggers a bug in the gamma function.

Enabling -ffast-math triggers a bug that traces back to `glibc-2.27-dev/include/bits/math-finite` about `__gammal_r_finite` not being defined. Example output is
```/nix/store/yjdnj9pcjgb09xif4ngmf13vb8npklys-glibc-2.27-dev/include/bits/math-finite.h:187:21: note: suggested alternative: '__gamma_r_finite'
In file included from /nix/store/6a1djj4dvsd8bdvs544krj64zlq2d1xf-gcc-7.4.0/include/c++/7.4.0/cmath:45:0,
                 from /nix/store/6a1djj4dvsd8bdvs544krj64zlq2d1xf-gcc-7.4.0/include/c++/7.4.0/math.h:36,
                 from shared/cube.h:13,
                 from engine/engine.h:5,
                 from game/game.h:4,
                 from game/ai.cpp:1:
/nix/store/yjdnj9pcjgb09xif4ngmf13vb8npklys-glibc-2.27-dev/include/bits/math-finite.h: In function '_Float128 tgammaf128(_Float128)':
/nix/store/yjdnj9pcjgb09xif4ngmf13vb8npklys-glibc-2.27-dev/include/bits/math-finite.h:187:21: error: '____gammaf128_r_finite' was not declared in this scope
   _Mdouble_ __res = __REDIRTO (gamma, _r) (__d, &__local_signgam);```
