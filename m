From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quartus requires i686-linux to build on x86_64-linux
Date: Sat, 02 May 2020 01:36:55 +0000
Message-ID: <86506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86506
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, `quartus-prime-lite` fails to build with this error on x86_64-linux:
```
$ nix-build -E "with import ./default.nix {}; pkgs.quartus-prime-lite"
these derivations will be built:
  /nix/store/wym8x12v6afz1aybfabk0ihbqf0x2ghs-freetype-2.10.1.drv
  /nix/store/qnjjxj5c17ngqkrlyy1l81a955m2i8v9-fontconfig-2.12.6.drv
  /nix/store/jsdivm9rzcdvsqv6rnqa76s1wzcm8niq-libXft-2.3.3.drv
  /nix/store/4zdv8s32x5g09grycmbjrw1c2jxlk0sq-quartus-prime-lite-usr-target.drv
  /nix/store/bcdck5l2s2n6g6s2j7c6yyvidb6imgi0-freetype-2.10.1.drv
  /nix/store/pdcm066b6fxr6wv2vw6lwjlrqgx5alwn-config-compat.patch.drv
  /nix/store/zsivw8p4mz11a437xb5jvi80nzjd4hzn-fontconfig-2.12.6.drv
  /nix/store/f3lbvp6h1cbrjqgvnb2gmf324rc5qs0y-libXft-2.3.3.drv
  /nix/store/8f3brj1lm8vfrdjxjq64003zrbsj52f0-quartus-prime-lite-usr-multi.drv
  /nix/store/dwzhr9216m7lqvqccqivzwgmw8lb5g01-quartus-prime-lite-fhs.drv
  /nix/store/6058iz60gpwglpryz4f44vzssii3xs0g-quartus-prime-lite-init.drv
  /nix/store/7iafhc9gijdn0l6418gj0iym7fj8asmz-quartus-prime-lite-unwrapped-19.1.0.670.drv
  /nix/store/09yclccbazvibcw61zj3lrsg4zcq0zll-quartus-prime-lite.drv
these paths will be fetched (0.34 MiB download, 1.95 MiB unpacked):
  /nix/store/0p8g02awmk740mxpnqlnwjk4vghl59yq-freetype-2.10.1-dev
  /nix/store/1m9r729wa560srby0zwkcwyxnzp1a964-fontconfig-2.12.6-dev
  /nix/store/6hz7bdaxyrgm52j1xsc3vajy2iwmrf88-libpng-apng-1.6.37-dev
  /nix/store/9247j6yyly100wz7nmqfnb0bway08ny7-libpng-1.2.59-dev
  /nix/store/bmwf5mkrz5x3wgcbh4qrkzkcqc382fyz-libxslt-1.1.34-dev
  /nix/store/d4dwn44nsh4z170brf5f5c64hdmzb3sn-libxml2-2.9.10-dev
  /nix/store/m7zzxlw2r9gsin4yqmbffl6lqpn85rpb-fontconfig-2.12.6-bin
building '/nix/store/7iafhc9gijdn0l6418gj0iym7fj8asmz-quartus-prime-lite-unwrapped-19.1.0.670.drv'...
error: a 'i686-linux' with features {} is required to build '/nix/store/pdcm066b6fxr6wv2vw6lwjlrqgx5alwn-config-compat.patch.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

This issue seems to be coming from `substiteAll` used in `fontconfig`, but after digging for a while I wasn't able to work out how the `platform` was being set to `i686-linux` for `substitueAll`; seems a 32-bit bash is being used?

```
$ nix show-derivation /nix/store/pdcm066b6fxr6wv2vw6lwjlrqgx5alwn-config-compat.patch.drv
{
  "/nix/store/pdcm066b6fxr6wv2vw6lwjlrqgx5alwn-config-compat.patch.drv": {
    "outputs": {
      "out": {
        "path": "/nix/store/fm0ix13flkhvavccs85x2jvjj80gp78l-config-compat.patch"
      }
    },
    "inputSrcs": [
      "/nix/store/4vq3350zc6sqnibkqpgic2d6cvi1r9hq-substitute-all.sh",
      "/nix/store/nhfili4xslqbbrm2cw236vm2w3yqq2yc-config-compat.patch"
    ],
    "inputDrvs": {
      "/nix/store/15p06bmkvrkfqdv7dd9dj1nlm9zkkw6f-bash-4.4-p23.drv": [
        "out"
      ],
      "/nix/store/dx7lq49sagb9sh1ymcvryj2y2f8ly4ab-stdenv-linux.drv": [
        "out"
      ]
    },
    "platform": "i686-linux",
    "builder": "/nix/store/aikkh4qin26v6m645q35205zn7krmsz7-bash-4.4-p23/bin/bash",
    "args": [
      "-e",
      "/nix/store/4vq3350zc6sqnibkqpgic2d6cvi1r9hq-substitute-all.sh"
    ],
    "env": {
      "allowSubstitutes": "",
      "buildInputs": "",
      "builder": "/nix/store/aikkh4qin26v6m645q35205zn7krmsz7-bash-4.4-p23/bin/bash",
      "configVersion": "2.11",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "name": "config-compat.patch",
      "nativeBuildInputs": "",
      "out": "/nix/store/fm0ix13flkhvavccs85x2jvjj80gp78l-config-compat.patch",
      "outputs": "out",
      "patches": "",
      "preferLocalBuild": "1",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "src": "/nix/store/nhfili4xslqbbrm2cw236vm2w3yqq2yc-config-compat.patch",
      "stdenv": "/nix/store/bmn8mag0r2r663fg5lvxr8cllq0bhb06-stdenv-linux",
      "strictDeps": "",
      "system": "i686-linux"
    }
  }
}

$ file /nix/store/aikkh4qin26v6m645q35205zn7krmsz7-bash-4.4-p23/bin/bash
/nix/store/aikkh4qin26v6m645q35205zn7krmsz7-bash-4.4-p23/bin/bash: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/jcw4zh252f8ivragssh3809ndy0kvyf0-glibc-2.30/lib/ld-linux.so.2, for GNU/Linux 2.6.32, not stripped
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86506
