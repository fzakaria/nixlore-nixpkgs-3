From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass CARGO_HOME on more invocations of cargo
Date: Fri, 02 Aug 2019 23:22:26 +0000
Message-ID: <61194.rc310324151@nixpkgs.nixlore.dev>
In-Reply-To: <61194.patch.d767bcb8b9ac@nixpkgs.nixlore.dev>
References: <61194@nixpkgs.nixlore.dev> <61194.patch.d767bcb8b9ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61194#discussion_r310324151
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -121,6 +122,7 @@ in stdenv.mkDerivation (args // {
>    checkPhase = args.checkPhase or ''
>      runHook preCheck
>      echo "Running cargo test"
> +    export CARGO_HOME=$(pwd)

I would rather set it to `$TMPDIR` though. And it only needs to be set once - maybe in the `configurePhase`?
