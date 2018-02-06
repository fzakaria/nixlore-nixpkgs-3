From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:47:58 +0000
Message-ID: <34645.rc166192472@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.37c2ac90e681@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.37c2ac90e681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166192472
X-GitHub-Login: Ericson2314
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

Could we add `-DCMAKE_CROSSCOMPILING` here by any chance?
