From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: 2.2.2 -> 2.2.4
Date: Wed, 13 Feb 2019 23:12:50 +0000
Message-ID: <54792.rc256630663@nixpkgs.nixlore.dev>
In-Reply-To: <54792.patch.35a773352935@nixpkgs.nixlore.dev>
References: <54792@nixpkgs.nixlore.dev> <54792.patch.35a773352935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54792#discussion_r256630663
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pybind11/default.nix b/pkgs/development/libraries/pybind11/default.nix
> @@ -1,23 +1,27 @@
> [...]
>    nativeBuildInputs = [ cmake ];
> +  checkInputs = with python.pkgs; [ catch eigen pytest numpy scipy];
>  
> -  # disable tests as some tests (test_embed/test_interpreter) are failing at the moment
> -  cmakeFlags = [
> -     "-DPYTHON_EXECUTABLE=${python.interpreter}"
> -     "-DPYBIND11_TEST=0"
> +  # Disable test_cmake_build test, which fails in sandbox (#1355)

I'd prefer a complete link to the issue
