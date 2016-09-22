From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Thu, 22 Sep 2016 12:01:41 +0000
Message-ID: <18837.rc80025157@nixpkgs.nixlore.dev>
In-Reply-To: <18837.patch.0f06454a94ec@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.patch.0f06454a94ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80025157
X-GitHub-Login: groxxda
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

you probably need to add the gtest stuff to `(native)buildInputs` and then override `buildPhase` like this:

```
buildPhase = ''
cd build
utest/utest --path ../examples/data/
'';
doCheck = true;
```
