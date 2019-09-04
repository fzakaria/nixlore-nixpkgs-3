From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Wed, 04 Sep 2019 01:30:20 +0000
Message-ID: <68014.rc320540192@nixpkgs.nixlore.dev>
In-Reply-To: <68014.r283336181@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.r283336181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r320540192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "mkl-dnn";
> +    rev = "v${version}";
> +    sha256 = "0lf14a4j511pydyz78wwbl6hifbq86m3dy119iss9cvz8zzrdyvw";
> +  };
> +

I would also add different output paths
```suggestion
  outputs = [ "out" "dev" "doc" ];
```

cleans up the outputs quite a bit:
default:
```
$ tree ./results/mkldnn/
./results/mkldnn/
├── include
│   ├── mkldnn_config.h
│   ├── mkldnn_debug.h
│   ├── mkldnn.h
│   ├── mkldnn.hpp
│   ├── mkldnn_types.h
│   └── mkldnn_version.h
├── lib
│   ├── cmake
│   │   └── mkldnn
│   │       ├── mkldnn-config.cmake
│   │       ├── mkldnn-config-version.cmake
│   │       ├── mkldnn-targets.cmake
│   │       └── mkldnn-targets-release.cmake
│   ├── libmkldnn.so -> libmkldnn.so.1
│   ├── libmkldnn.so.1 -> libmkldnn.so.1.0
│   └── libmkldnn.so.1.0
└── share
    └── doc
        └── mkldnn
            └── LICENSE

7 directories, 14 files
```


Post multi-output "out":
```
$ tree ./result
./result
└── lib
    ├── libmkldnn.so -> libmkldnn.so.1
    ├── libmkldnn.so.1 -> libmkldnn.so.1.0
    └── libmkldnn.so.1.0
```
post-multi-output dev:
```
$ tree ./result-dev
./result-dev
├── include
│   ├── mkldnn_config.h
│   ├── mkldnn_debug.h
│   ├── mkldnn.h
│   ├── mkldnn.hpp
│   ├── mkldnn_types.h
│   └── mkldnn_version.h
├── lib
│   └── cmake
│       └── mkldnn
│           ├── mkldnn-config.cmake
│           ├── mkldnn-config-version.cmake
│           ├── mkldnn-targets.cmake
│           └── mkldnn-targets-release.cmake
└── nix-support
    └── propagated-build-inputs
```
post-multi-output doc:
```
$ tree ./result-doc
./result-doc
└── share
    └── doc
        └── mkldnn
            └── LICENSE

3 directories, 1 file
```

Also saves a small amount of space for the default closure:
```
[nix-shell:~/.cache/nix-review/pr-68014]$ nix path-info -Sh ./results/mkldnn
/nix/store/zrrj671vf2l04p79r8sc39idjy3fbhd0-mkldnn-1.0.2          49.2M

[nix-shell:~/.cache/nix-review/pr-68014]$ nix path-info -Sh ./result
/nix/store/r22kq0jvvxgndcyywvddgcm7sfc2cq4n-mkldnn-1.0.2          48.8M
```
