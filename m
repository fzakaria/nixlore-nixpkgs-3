From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Wed, 30 Oct 2019 14:30:10 +0000
Message-ID: <71684.rc340649129@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340649129
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -0,0 +1,278 @@
> [...]
> +
> +
> +  testDriver = let
> +    testDriverScript = ./test-driver/test-driver.py;
> +  in stdenv.mkDerivation {
> +    name = "nixos-test-driver";
> +
> +    buildInputs = [ makeWrapper python3Full ]

`python3` should be enough, and `makeWrapper` belongs to `nativeBuildInputs`.
