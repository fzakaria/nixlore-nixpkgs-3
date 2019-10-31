From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Thu, 31 Oct 2019 17:35:03 +0000
Message-ID: <67187.rc341275098@nixpkgs.nixlore.dev>
In-Reply-To: <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev> <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#discussion_r341275098
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doCheck = false;
> +
> +  installTargets = "install-tiledb";
> +
> +  meta = with lib; {
> +    description = "TileDB allows you to manage the massive dense and sparse multi-dimensional array data";
> +    homepage = https://github.com/TileDB-Inc/TileDB;
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    platforms = [ "x86_64-linux"];
```
to avoid hydra trying to constantly attempt to build aarch, as it errors:
```
/build/source/external/src/blosc/shuffle.cc:280:4: error: #warning Hardware-acceleration detection not implemented for the target architecture. Only the generic shuffle/unshuffle routines will be available. [-Werror=cpp]
   #warning Hardware-acceleration detection not implemented for the target architecture. Only the generic shuffle/unshuffle routines will be available.
    ^~~~~~~
[ 96%] Building CXX object tiledb/CMakeFiles/TILEDB_CORE_OBJECTS.dir/__/external/src/blosc/shuffle-generic.cc.o
/build/source/external/src/blosc/shuffle.cc: In function 'blosc::shuffle_implementation_t blosc::get_shuffle_implementation()':
/build/source/external/src/blosc/shuffle.cc:290:22: error: unused variable 'cpu_features' [-Werror=unused-variable]
   blosc_cpu_features cpu_features = blosc_get_cpu_features();
                      ^~~~~~~~~~~~
cc1plus: all warnings being treated as errors
```
