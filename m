From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Fri, 23 Sep 2016 12:08:17 +0000
Message-ID: <18837.rc80231852@nixpkgs.nixlore.dev>
In-Reply-To: <18837.rc80025157@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.rc80025157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80231852
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  inherit eigen;
> +  cmakeFlags = "
> +    -DEIGEN_INCLUDE_DIR=${eigen}/include/eigen3
> +  ";
> +
> +  # doCheck = true;
> +  # checkTarget = "test";
> +  # TODO: https://github.com/ethz-asl/libpointmatcher#testing

@groxxda I'm getting `cd build: No such File ...` after the build phase.

I had assumed it the check phase working directory would start in the source directory?

I tried with `nix-build -K -A libpointmatcher` and inspected the `/tmp/nix-build-...` location. `build/utest/utest` is definitely there. Do I need to use some variable like `cd ${foo}/build` ?
