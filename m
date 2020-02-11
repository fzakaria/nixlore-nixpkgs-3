From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: run tests, fix install tree
Date: Tue, 11 Feb 2020 03:15:20 +0000
Message-ID: <79790.rc377430809@nixpkgs.nixlore.dev>
In-Reply-To: <79790.patch.823cd70bc110@nixpkgs.nixlore.dev>
References: <79790@nixpkgs.nixlore.dev> <79790.patch.823cd70bc110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79790#discussion_r377430809
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -22,12 +22,18 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  doCheck = true;
> +  # The cmake install gets tripped up and installs a nix tree into $out, in
> +  # addition to the correct install; clean it up.
> +  postInstall = ''
> +    rm -r $out/nix
> +  '';

On master, we seem to have gained a superfluous install tree:
```
$ nix build -f . dnnl.{out,dev,doc}; tree result*
result
├── lib
│   ├── libdnnl.so -> libdnnl.so.1
│   ├── libdnnl.so.1 -> libdnnl.so.1.2
│   └── libdnnl.so.1.2
└── nix
    └── store
        └── wmf3lp0bxz8r0vnyfx2zrg9ynhhrn9al-dnnl-1.2
            └── lib
                ├── cmake
                │   └── mkldnn
                ├── libmkldnn.so -> libdnnl.so
                ├── libmkldnn.so.1 -> libdnnl.so.1
                └── libmkldnn.so.1.2 -> libdnnl.so.1.2
result-1-dev
├── include
│   ├── dnnl_config.h
│   ├── dnnl_debug.h
│   ├── dnnl.h
│   ├── dnnl.hpp
│   ├── dnnl_types.h
│   ├── dnnl_version.h
│   ├── mkldnn_config.h
│   ├── mkldnn_debug.h
│   ├── mkldnn_dnnl_mangling.h
│   ├── mkldnn.h
│   ├── mkldnn.hpp
│   ├── mkldnn_types.h
│   └── mkldnn_version.h
├── lib
│   └── cmake
│       └── dnnl
│           ├── dnnl-config.cmake
│           ├── dnnl-config-version.cmake
│           ├── dnnl-targets.cmake
│           └── dnnl-targets-release.cmake
└── nix-support
    └── propagated-build-inputs
result-2-doc
└── share
    └── doc
        └── dnnl
            ├── LICENSE
            └── README

15 directories, 26 files
```

On this PR:
```
$ nix build -f . dnnl.{out,dev,doc}; tree result*
result
└── lib
    ├── libdnnl.so -> libdnnl.so.1
    ├── libdnnl.so.1 -> libdnnl.so.1.2
    └── libdnnl.so.1.2
result-1-dev
├── include
│   ├── dnnl_config.h
│   ├── dnnl_debug.h
│   ├── dnnl.h
│   ├── dnnl.hpp
│   ├── dnnl_types.h
│   ├── dnnl_version.h
│   ├── mkldnn_config.h
│   ├── mkldnn_debug.h
│   ├── mkldnn_dnnl_mangling.h
│   ├── mkldnn.h
│   ├── mkldnn.hpp
│   ├── mkldnn_types.h
│   └── mkldnn_version.h
├── lib
│   └── cmake
│       └── dnnl
│           ├── dnnl-config.cmake
│           ├── dnnl-config-version.cmake
│           ├── dnnl-targets.cmake
│           └── dnnl-targets-release.cmake
└── nix-support
    └── propagated-build-inputs
result-2-doc
└── share
    └── doc
        └── dnnl
            ├── LICENSE
            └── README

9 directories, 23 files
```
