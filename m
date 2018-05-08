From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: -Werror=format-security for default gcc flags
Date: Tue, 08 May 2018 17:31:24 +0000
Message-ID: <40182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40182
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It seems as if -Werror=format-security is added somewhere, somehow, to gcc flags. This causes 
https://www.zephyrproject.org/ to fail to build on my local machine.

### Steps to reproduce

Use a default.nix with nix-shell with stdenv, ncurses, and cmake.

``` sh
git clone https://github.com/zephyrproject-rtos/zephyr
cd zephyr
mkdir build
cd build
cmake ../scripts
make
```

## Technical details

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40182
