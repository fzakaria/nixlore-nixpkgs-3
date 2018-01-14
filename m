From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woof: init at 2012-05-31
Date: Sun, 14 Jan 2018 17:52:11 +0000
Message-ID: <33861.rc161405014@nixpkgs.nixlore.dev>
In-Reply-To: <33861.rc161404555@nixpkgs.nixlore.dev>
References: <33861@nixpkgs.nixlore.dev> <33861.rc161404555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33861#discussion_r161405014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woof/default.nix b/pkgs/tools/misc/woof/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  
> +  src = fetchurl {
> +    url = "http://www.home.unix-ag.org/simon/woof-${version}.py";
> +    sha256 = "d84353d07f768321a1921a67193510bf292cf0213295e8c7689176f32e945572";
> +  };
> +
> +  buildInputs = [ python ];
> +  runtimeDeps = [ python ];

Actually, I've never seen `runtimeDeps` before. But when I tested, it worked without.
The manual has a nice overview: https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes
Essentially, `buildInputs` are for run-time dependencies whereas `nativeBuildInputs` are for build-time dependencies.
