From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmqpp: init at 1.2.0
Date: Fri, 16 Sep 2016 19:37:52 +0000
Message-ID: <18643.rc79237184@nixpkgs.nixlore.dev>
In-Reply-To: <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
References: <18643@nixpkgs.nixlore.dev> <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18643#discussion_r79237184
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/czmqpp/default.nix b/pkgs/development/libraries/czmqpp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  configurePhase = ''
> +    autoreconf -i
> +    ./configure --prefix=$out
> +  '';
> +
> +  buildPhase = "make";
> +
> +  installPhase = "make install";

`buildPhase` and `installPhase` can be removed since they use the default
