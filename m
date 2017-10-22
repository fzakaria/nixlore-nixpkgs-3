From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exec format error when installing bumblebee
Date: Sun, 22 Oct 2017 22:24:03 +0000
Message-ID: <30702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30702
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I add bumblebee to my /etc/nixos/configuration.nix and try to rebuild, I get an exec format error:

`building path(s) ‘/nix/store/wbpi4gng0cvcl6i7svfax9397ksx6wvs-NVIDIA-Linux-x86-384.90.run’
building path(s) ‘/nix/store/clkn8k8dvka3fi0qkzfh8d41li9fm5g1-patchutils-0.3.3’
while setting up the build environment: executing ‘/nix/store/wmcrngsxkg8v1vris1fdk1219vdrw3ld-bash-4.4-p12/bin/bash’: Exec format error
builder for ‘/nix/store/c8bj3d1ri1c37l9qql3zdbq01v1d9g1q-NVIDIA-Linux-x86-384.90.run.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/q23b1fsclqnnfslyzfvlh379fayk27xr-nvidia-x11-384.90.drv’: 1 dependencies couldn't be built
killing process 25345
killing process 3739
cannot build derivation ‘/nix/store/87sg5rk2ml5swndsslc68qfbvr5ywrdf-bumblebee-3.2.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jjjjap0lcrkizpmbi9i4jkkiz9rd9wmi-primusrun.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0ssi68c6jhqz4sxkr2mlxn21kzcbwn20-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kr5z5i7wv80f31zglqahrfxisi837ga8-unit-bumblebeed.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sn0gd52n3pdhs1xza6i0nigblg4sy4m8-nixos-system-dseNix-18.03pre118328.6d86fcb86d.drv’: 1 dependencies couldn't be built`

### Steps to reproduce
- add ` hardware.bumblebee = { 
    enable = true;
    driver = "nvidia";
  };  
`
- fail to buold


## Technical details

* System: 18.03pre118328.6d86fcb86d (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre118328.6d86fcb86d
* Sandboxing enabled: Nope

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30702
