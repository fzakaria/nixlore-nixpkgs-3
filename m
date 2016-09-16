From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmqpp: init at 1.2.0
Date: Fri, 16 Sep 2016 19:35:36 +0000
Message-ID: <18643.rc79236875@nixpkgs.nixlore.dev>
In-Reply-To: <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
References: <18643@nixpkgs.nixlore.dev> <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18643#discussion_r79236875
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/czmqpp/default.nix b/pkgs/development/libraries/czmqpp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # https://github.com/zeromq/czmqpp/issues/42
> +  patches = [ ./socket.patch ];
> +
> +  configurePhase = ''
> +    autoreconf -i
> +    ./configure --prefix=$out
> +  '';

You could just add `autoreconfHook` as `nativeBuildInput` and remove `configurePhase` and all current `buildInputs` :wink:
