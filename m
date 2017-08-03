From: "hazedine" <hazedine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cuda-8.0 derivation does not build
Date: Thu, 03 Aug 2017 20:24:42 +0000
Message-ID: <27913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27913
X-GitHub-Login: hazedine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to install tensorflow with cuda on centos 6.x, but it fails to build cuda. Side note: cuda+cudnn are already installed in /usr/local/cuda-8.0.

### Steps to reproduce
```
$ ls -lhrt /dev/tty
crw-rw-rw-. 1 root tty 5, 0 Aug  3 16:02 /dev/tty
$ bash <(curl https://nixos.org/nix/install)
$ source ~/.nix-profile/etc/profile.d/nix.sh
$ mkdir -p ~/.config/nixpkgs/
$ echo  { allowUnfree = true; } > ~/.config/nixpkgs/config.nix
$ nix-shell -p python27Packages.tensorflowWithCuda

cuda-linux64-rel-8.0.61-21551265.run: line 136: /dev/tty: No such device or address
..../nix/store/5h0dx5q0dzkm6d8kbdr5flplb2rgmsd1-stdenv/setup: line 924: 30891 Terminated              sh cuda-linux64-rel-8.0.61-*.run --keep --noexec
[...]
builder for ‘/nix/store/afmc4aaycs70bc9vnpzbra53h0n8ffm4-cudatoolkit-8.0.61.drv’ failed with exit code 143
cannot build derivation ‘/nix/store/c8vcwnslfx1ivn1n0pzl0jpvvxnai8pf-python2.7-tensorflow-1.1.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/c8vcwnslfx1ivn1n0pzl0jpvvxnai8pf-python2.7-tensorflow-1.1.0.drv’ failed
```
## Technical details

* System: CentOS release 6.9 (Final)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre111456.d4ef5ac0e9"
* Sandboxing enabled: /etc/nix/nix.conf does not exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27913
