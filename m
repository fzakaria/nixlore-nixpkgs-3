From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: fix build and skip impure test
Date: Thu, 09 Jan 2020 15:23:21 +0000
Message-ID: <77376.rc364798964@nixpkgs.nixlore.dev>
In-Reply-To: <77376.patch.4b102f0f0718@nixpkgs.nixlore.dev>
References: <77376@nixpkgs.nixlore.dev> <77376.patch.4b102f0f0718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77376#discussion_r364798964
X-GitHub-Login: veprbl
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

~~This is impure?~~ edit: didn't notice you disable it
