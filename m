From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 15:08:00 +0000
Message-ID: <34645.rc166332018@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166192472@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166192472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166332018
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

Ha! I was googling/grep'ing using the wrong string, silly rabbit.

Yes, I remembered correctly.  Here's the docs for that variable: https://cmake.org/cmake/help/latest/variable/CMAKE_CROSSCOMPILING.html

(which imply if cmake "knew" about the cross-compilation we were doing it would set this to true for us)
