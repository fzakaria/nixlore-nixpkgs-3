From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Sat, 11 May 2019 00:16:23 +0000
Message-ID: <60539.rc283073383@nixpkgs.nixlore.dev>
In-Reply-To: <60539.rc282883165@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev> <60539.rc282883165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#discussion_r283073383
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -42,13 +40,33 @@ stdenv.mkDerivation {
> [...]
> +    for i in ./scripts/*.py; do
> +      patchShebangs $i
> +    done
> +    for i in ./test/*.sh; do
> +      patchShebangs $i
> +    done
> +    TERM=xterm ./scripts/tests.sh
> +    popd

We always `pushd ..`, so it is probably fine
