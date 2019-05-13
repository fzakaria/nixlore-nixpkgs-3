From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Mon, 13 May 2019 21:34:19 +0000
Message-ID: <61462.rc283546775@nixpkgs.nixlore.dev>
In-Reply-To: <61462.rc283463016@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev> <61462.rc283463016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462#discussion_r283546775
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -87,6 +86,7 @@ stdenv.mkDerivation rec {
>    checkPhase = ''
>      runHook preCheck
>  
> +    make tests -j $NIX_BUILD_CORES

I tried ([patch](https://pastebin.com/qSJaTT90)) to set `CTEST_CUSTOM_TESTS_IGNORE` (and friends: `CTEST_CUSTOM_MEMCHECK_IGNORE`, `CTEST_CUSTOM_COVERAGE_EXCLUDE`) via `cmakeFlags` but this is ignored by the default `checkPhase`: It runs the test and fails.

I could generate a `CTestCustom.cmake` in the build tree but I'm not convinced this is the way to go. I feel like it would add more complexity than redefining `checkPhase`.
