From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Wed, 30 Oct 2019 14:32:14 +0000
Message-ID: <71684.rc340650586@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340650586
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -0,0 +1,278 @@
> [...]
> +
> +  testDriver = let
> +    testDriverScript = ./test-driver/test-driver.py;
> +  in stdenv.mkDerivation {
> +    name = "nixos-test-driver";
> +
> +    buildInputs = [ makeWrapper python3Full ]
> +      ++ (with python3Packages; [ pylint black]);

`pylint` and `black` are `checkInputs`.
