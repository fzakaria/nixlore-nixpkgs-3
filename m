From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reportlab: remove test files that require network for the tests to pass
Date: Mon, 30 Jul 2018 22:03:03 +0000
Message-ID: <44244.rc206336974@nixpkgs.nixlore.dev>
In-Reply-To: <44244.rc206336305@nixpkgs.nixlore.dev>
References: <44244@nixpkgs.nixlore.dev> <44244.rc206336305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44244#discussion_r206336974
X-GitHub-Login: dotlambda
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

I don't think that's necessary. Thanks a lot for your work!
