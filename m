From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reportlab: remove test files that require network for the tests to pass
Date: Mon, 30 Jul 2018 22:00:07 +0000
Message-ID: <44244.rc206336305@nixpkgs.nixlore.dev>
In-Reply-To: <44244.patch.82e56a56ec83@nixpkgs.nixlore.dev>
References: <44244@nixpkgs.nixlore.dev> <44244.patch.82e56a56ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44244#discussion_r206336305
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
> @@ -23,12 +23,17 @@ in buildPythonPackage rec {
> [...]
>  
>    postPatch = ''
> -    rm tests/test_graphics_barcode.py
> +    # Remove all the test files that require access to the internet to pass.
> +    rm tests/test_lib_utils.py
> +    rm tests/test_platypus_general.py
> +
> +    # Remove the tests that require Vera fonts installed

@dotlambda I can probably figure out how to get Vera font for the test, (I tried adding `pkgs.ttf-bitstream-vera` to the `checkInputs` but it did not work).

@dotlambda PTAL.
