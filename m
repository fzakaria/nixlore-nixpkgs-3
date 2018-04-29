From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Sun, 29 Apr 2018 22:03:28 +0000
Message-ID: <37254.rc184896460@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.6c7fb304c7c4@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.6c7fb304c7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r184896460
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/setup.nix b/pkgs/development/haskell-modules/setup.nix
> @@ -0,0 +1,42 @@
> [...]
> +''
> +} @ args:
> +stdenv.mkDerivation (rec {
> +  name = "Setup";
> +
> +  phases = [ "buildPhase" ];
> +
> +  buildInputs = [ ghc ] ++ setupHaskellDepends;

I think `ghc` should go to `nativeBuildInputs`.
