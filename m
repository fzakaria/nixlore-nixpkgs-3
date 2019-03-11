From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add more CMake flags
Date: Mon, 11 Mar 2019 11:57:00 +0000
Message-ID: <56391.rc264198732@nixpkgs.nixlore.dev>
In-Reply-To: <56391.patch.91f0c848f496@nixpkgs.nixlore.dev>
References: <56391@nixpkgs.nixlore.dev> <56391.patch.91f0c848f496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56391#discussion_r264198732
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -60,6 +60,10 @@ cmakeConfigurePhase() {
>      # correctly detect our clang compiler
>      cmakeFlags="-DCMAKE_POLICY_DEFAULT_CMP0025=NEW $cmakeFlags"
>  
> +    if [ -z "$dontDisableStatic" ]; then
> +        cmakeFlags="-DBUILD_SHARED_LIBS=ON -DBUILD_STATIC_LIBS=OFF $cmakeFlags"

CMake does not have `BUILD_STATIC_LIBS` option: its meaning is project-dependent and by default it's unset. I don't think we should disable it here.

My impression is that smaller (single library) projects indeed depend on `BUILD_SHARED_LIBS` to select between static and shared build, as the new variable `dontDisableStatic` implies, but the effect of `BUILD_SHARED_LIBS` on larger projects is completely different.
