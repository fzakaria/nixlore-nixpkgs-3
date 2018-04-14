From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcalc: init at 1.23
Date: Sat, 14 Apr 2018 10:33:22 +0000
Message-ID: <38796.rc181548638@nixpkgs.nixlore.dev>
In-Reply-To: <38796.patch.88ec61f7ca9d@nixpkgs.nixlore.dev>
References: <38796@nixpkgs.nixlore.dev> <38796.patch.88ec61f7ca9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38796#discussion_r181548638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/lcalc/default.nix b/pkgs/development/libraries/science/math/lcalc/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    })
> +
> +    # based on gentoos makefile patch -- fix paths, adhere to flags
> +    ./makefile.patch
> +  ];
> +
> +  installFlags = [
> +    "DESTDIR=${placeholder "out"}"

Can you try using prefix here too?
