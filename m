From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.pelican:_Add_patch_from_upstream?= =?utf-8?q?_for_failing_tests_with=E2=80=A6?=
Date: Fri, 31 Jul 2020 06:08:08 +0000
Message-ID: <87600.rc463422371@nixpkgs.nixlore.dev>
In-Reply-To: <87600.patch.b8ac72a81120@nixpkgs.nixlore.dev>
References: <87600@nixpkgs.nixlore.dev> <87600.patch.b8ac72a81120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87600#discussion_r463422371
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
> @@ -48,6 +48,11 @@ buildPythonPackage rec {
>      nose
>    ];
>  
> +  patches = [
> +    # fix for updated pygments version. Remove when updating to new version.
> +    ./pygments-tests.patch

Is this taken from a pull request? If so it would be nice to use `fetchpatch` on the commit url instead of adding the patch to nixpkgs.
