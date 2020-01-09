From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: fix build and skip impure test
Date: Thu, 09 Jan 2020 15:27:10 +0000
Message-ID: <77376.rc364801334@nixpkgs.nixlore.dev>
In-Reply-To: <77376.rc364798964@nixpkgs.nixlore.dev>
References: <77376@nixpkgs.nixlore.dev> <77376.rc364798964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77376#discussion_r364801334
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -42,17 +47,14 @@ stdenv.mkDerivation rec {
>        rm ldc-${version}-src/tests/d2/dmd-testsuite/fail_compilation/mixin_gc.d
>        rm ldc-${version}-src/tests/d2/dmd-testsuite/runnable/xtest46_gc.d
>        rm ldc-${version}-src/tests/d2/dmd-testsuite/runnable/testptrref_gc.d
> +
> +      # test depends on current year

So far as I can tell, the test generates documentation and compares against expected output:

https://github.com/ldc-developers/dmd-testsuite/blob/04f77cac6a01d81e5f2d44f4b479bb4eeff66503/compilable/extra-files/ddocYear-postscript.sh#L3-L6

With expected output including

https://github.com/ldc-developers/dmd-testsuite/blob/04f77cac6a01d81e5f2d44f4b479bb4eeff66503/compilable/extra-files/ddocYear.html#L540

The script seems to have support for using the token `__YEAR__` to generate the correct expectation, but the token doesn't appear in the expected output. There's a patch to update this from 2019 to 2020: https://github.com/ldc-developers/dmd-testsuite/commit/04f77cac6a01d81e5f2d44f4b479bb4eeff66503
