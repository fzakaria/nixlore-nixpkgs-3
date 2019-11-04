From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Mon, 04 Nov 2019 18:19:24 +0000
Message-ID: <71684.rc342196956@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r342196956
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -0,0 +1,279 @@
> [...]
> +  testDriver = let
> +    testDriverScript = ./test-driver/test-driver.py;
> +  in stdenv.mkDerivation {
> +    name = "nixos-test-driver";
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +    buildInputs = [ python3 ];
> +    checkInputs = with python3Packages; [ pylint black];

```suggestion
    checkInputs = with python3Packages; [ pylint black ];
```
