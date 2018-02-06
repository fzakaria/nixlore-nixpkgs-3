From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 15:04:04 +0000
Message-ID: <34645.rc166330739@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166192472@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166192472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166330739
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -33,7 +33,15 @@ cmakeConfigurePhase() {
>          # By now it supports linux builds only. We should set the proper
>          # CMAKE_SYSTEM_NAME otherwise.
>          # http://www.cmake.org/Wiki/CMake_Cross_Compiling
> -        cmakeFlags="-DCMAKE_CXX_COMPILER=$crossConfig-g++ -DCMAKE_C_COMPILER=$crossConfig-gcc $cmakeFlags"
> +        #

I could be mistaken or remembering incorrectly but... I don't know that that is something one normally sets explicitly.  Rather, we set it when building LLVM so things works properly despite us not properly leveraging cmake's cross compilation features (which normally would set that value for us, maybe?).

The "right" way involves... I honestly don't know O:).  What we do here thought doesn't seem obviously broken in general, with other cmake-based builds, so maybe we're only missing something minor.

EDIT: Remove link to cross-compiling docs that are ALSO linked in the code right here! O:)
