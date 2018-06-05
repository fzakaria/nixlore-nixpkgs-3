From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Tue, 05 Jun 2018 20:08:29 +0000
Message-ID: <41453.rc193204905@nixpkgs.nixlore.dev>
In-Reply-To: <41453.patch.370f41b0e831@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev> <41453.patch.370f41b0e831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#discussion_r193204905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
> @@ -11,7 +11,17 @@
> [...]
> +let
> +  excludedTests = []
> +    # cython's testsuite is not working very well with libc++
> +    # We are however optimistic about things outside of testsuite still working
> +    ++ stdenv.lib.optionals (stdenv.cc.isClang or false) [ "cpdef_extern_func" "libcpp_algo" ]
> +    # Some tests in the test suite isn't working on aarch64. Disable them for
> +    # now until upstream finds a workaround.
> +    ++ stdenv.lib.optionals stdenv.isAarch64 [ "test_coerce_to_numpy" ]

Please add a link to the upstream issue.
