From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: fix on darwin; provide gflags
Date: Fri, 10 Jan 2020 19:38:52 +0000
Message-ID: <77451.rc365399142@nixpkgs.nixlore.dev>
In-Reply-To: <77451.patch.949104a1568e@nixpkgs.nixlore.dev>
References: <77451@nixpkgs.nixlore.dev> <77451.patch.949104a1568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77451#discussion_r365399142
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -20,9 +20,18 @@ stdenv.mkDerivation rec {
> [...]
> +    # The file in question is specific to bazel and does not influence the build result.
> +    rm BUILD
> +  '';
> +
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
> +  buildInputs = [ gflags ];

Perhaps should use the `propagatedBuildInputs`:
```
builder for '/nix/store/2sh6ayyd27csmp89dmhj52inca6cnl97-ceres-solver-1.14.0.drv' failed with exit code 2; last 10 log lines:
  In file included from /private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-ceres-solver-1.14.0.drv-0/ceres-solver-1.14.0/internal/ceres/block_random_access_sparse_matrix.cc:31:
  In file included from /private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-ceres-solver-1.14.0.drv-0/ceres-solver-1.14.0/internal/ceres/block_random_access_sparse_matrix.h:46:
  In file included from /private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-ceres-solver-1.14.0.drv-0/ceres-solver-1.14.0/internal/ceres/small_blas.h:40:
  /nix/store/vl1ab3177z3239b9m4va31d8s8jrgqxx-glog-0.4.0/include/glog/logging.h:86:10: fatal error: 'gflags/gflags.h' file not found
  #include <gflags/gflags.h>
           ^~~~~~~~~~~~~~~~~
  1 error generated.
```
The dependency was hardcoded into the logging.h:
```
#if 1
#include <gflags/gflags.h>
#endif
```
