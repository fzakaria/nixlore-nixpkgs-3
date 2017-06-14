From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Wed, 14 Jun 2017 21:47:04 +0000
Message-ID: <26580.rc122073265@nixpkgs.nixlore.dev>
In-Reply-To: <26580.patch.303a3f972eab@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev> <26580.patch.303a3f972eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#discussion_r122073265
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  doCheck = false;
> +
> +  patches = [ ./compiler.patch ];
> +  postPatch =
> +    let
> +      # Closure for running a command in a stdenv for building with given buildInputs
> +      wrapped = command: buildInputs:

Is it possible to use `makeWrapper`/`wrapProgram`?
