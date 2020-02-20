From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Thu, 20 Feb 2020 17:12:34 +0000
Message-ID: <73723.rc382139139@nixpkgs.nixlore.dev>
In-Reply-To: <73723.patch.8a79688e8efb@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.patch.8a79688e8efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r382139139
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sycl-info/default.nix b/pkgs/development/libraries/sycl-info/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    opencl-headers
> +    ocl-icd
> +    doctest
> +    lyra
> +  ];
> +
> +  nativeBuildInputs = [
> +    installShellFiles

```suggestion
```
I don't see a targeted script. the executable is a binary

```
$ tree ./results/sycl-info
./results/sycl-info
├── bin
│   └── sycl-info
├── include
│   └── target_selector
│       ├── color_scope.hpp
│       ├── config.hpp
│       ├── export.hpp
│       └── target_selector.hpp
├── lib
│   ├── cmake
│   │   ├── sycl-info
│   │   │   ├── sycl-info-config.cmake
│   │   │   ├── sycl-info-config-version.cmake
│   │   │   ├── sycl-info-targets.cmake
│   │   │   └── sycl-info-targets-release.cmake
│   │   └── target-selector
│   │       ├── target-selector-config.cmake
│   │       ├── target-selector-config-version.cmake
│   │       ├── target-selector-targets.cmake
│   │       └── target-selector-targets-release.cmake
│   ├── libtarget-selector.so -> libtarget-selector.so.0
│   ├── libtarget-selector.so.0 -> libtarget-selector.so.0.1
│   └── libtarget-selector.so.0.1
└── share
    ├── doc
    │   └── sycl-info.1.html
    ├── licenses
    │   ├── sycl-info
    │   │   └── LICENSES.TXT
    │   └── target-selector
    │       └── LICENSES.TXT
    └── man
        └── man1
            └── sycl-info.1.gz
```
