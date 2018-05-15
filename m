From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Remove crossConfig and add strictDeps
Date: Tue, 15 May 2018 11:36:18 +0000
Message-ID: <40529.rc188253985@nixpkgs.nixlore.dev>
In-Reply-To: <40529.patch.330ca731e88e@nixpkgs.nixlore.dev>
References: <40529@nixpkgs.nixlore.dev> <40529.patch.330ca731e88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40529#discussion_r188253985
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -29,20 +29,17 @@ cmakeConfigurePhase() {
> [...]
> +    #
> +    # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
> +    # strip. Otherwise they are taken to be relative to the source root of the
> +    # package being built.
> +    cmakeFlags="-DCMAKE_CXX_COMPILER=$CXX $cmakeFlags"
> +    cmakeFlags="-DCMAKE_C_COMPILER=$CC $cmakeFlags"
> +    cmakeFlags="-DCMAKE_AR=$(command -v $AR) $cmakeFlags"
> +    cmakeFlags="-DCMAKE_RANLIB=$(command -v $RANLAB) $cmakeFlags"

Typo.

Also these are now being set in native builds which doesn't seem very desirable.
