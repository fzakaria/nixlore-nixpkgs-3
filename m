From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-4: small improvements on Darwin and elsewhere
Date: Sat, 18 Mar 2017 18:57:21 +0000
Message-ID: <24014.c287566987@nixpkgs.nixlore.dev>
In-Reply-To: <24014@nixpkgs.nixlore.dev>
References: <24014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24014#issuecomment-287566987
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rerun `nox-review` here and it completed successfully.

```shell
/nix/store/m9pnn0bnaaigjln132d2kh8xsyhp10vl-clang-wrapper-4.0.0
Result in /run/user/1000/nox-review-tj77hy_q
total 0
lrwxrwxrwx 1 demo users 63 18 mars  18:48 result -> /nix/store/m9pnn0bnaaigjln132d2kh8xsyhp10vl-clang-wrapper-4.0.0
```

Checking the resulting derivation :

```bash
[demo@nixos:~]$ tree -ah /nix/store/m9pnn0bnaaigjln132d2kh8xsyhp10vl-clang-wrapper-4.0.0
/nix/store/m9pnn0bnaaigjln132d2kh8xsyhp10vl-clang-wrapper-4.0.0
├── [4.0K]  bin
│   ├── [  64]  as -> /nix/store/k8c23rwbrril65rmm7z1036h2makk012-binutils-2.28/bin/as
│   ├── [   7]  c++ -> clang++
│   ├── [   5]  cc -> clang
│   ├── [5.7K]  clang
│   ├── [5.8K]  clang++
│   ├── [5.7K]  cpp
│   ├── [5.5K]  ld
│   ├── [5.6K]  ld.bfd
│   └── [5.6K]  ld.gold
└── [4.0K]  nix-support
    ├── [1.7K]  add-flags.sh
    ├── [2.2K]  add-hardening.sh
    ├── [  63]  cc-cflags
    ├── [  63]  cc-ldflags
    ├── [  80]  dynamic-linker
    ├── [ 233]  libc-cflags
    ├── [  61]  libc-ldflags
    ├── [  96]  libc-ldflags-before
    ├── [  56]  orig-cc
    ├── [  55]  orig-libc
    ├── [  59]  orig-libc-dev
    ├── [   1]  propagated-native-build-inputs
    ├── [ 173]  propagated-user-env-packages
    ├── [1.4K]  setup-hook
    └── [1.2K]  utils.sh

2 directories, 24 files

[demo@nixos:~]$ /nix/store/m9pnn0bnaaigjln132d2kh8xsyhp10vl-clang-wrapper-4.0.0/bin/clang --version
clang version 4.0.0 (tags/RELEASE_400/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/m0wld6jq7xw2cnchrxijyri0xw44svpq-clang-4.0.0/bin

```
