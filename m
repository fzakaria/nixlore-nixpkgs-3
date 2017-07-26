From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox won't compile on current Nixos Unstable
Date: Wed, 26 Jul 2017 18:26:16 +0000
Message-ID: <27666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27666
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
'out/linux.amd64/release/bin/sdk/bindings/auth/include/VBoxAuth.h' -> '/nix/store/mcv4qrbq9famva1d00yig8sl7mn7vr78-virtualbox-5.1.24/libexec/virtualbox/sdk/bindings/auth/include/VBoxAuth.h'
Linking VirtualBox to /bin
Linking VBoxSDL to /bin
Linking rdesktop-vrdp to /bin
Linking VBoxManage to /bin
Linking VBoxBalloonCtrl to /bin
Linking VBoxHeadless to /bin
VBoxExtPackHelperApp: error: The extension pack file has changed (SHA-256 mismatch)
VBoxExtPackHelperApp: info: Validating extension pack '/nix/store/21h90pzv3iwv6dhbr5j0l60ypvgsxnx8-Oracle_VM_VirtualBox_Extension_Pack-5.1.24-117012.vbox-extpack' ('Oracle VM VirtualBox Extension Pack')...
rcExit=1
builder for ‘/nix/store/a3ls293rj2fpk93rvazv5s0md4af9p8x-virtualbox-5.1.24.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/mjp38d0imyyabpp0y8xmxagrrmsh12bs-nixos-system-subi-17.09pre111388.00512470ec.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mjp38d0imyyabpp0y8xmxagrrmsh12bs-nixos-system-subi-17.09pre111388.00512470ec.drv’ failed
```
### Steps to reproduce

Add to your configuration.nix
```
    # Enable Virtualbox
    virtualisation.virtualbox.host.enable = true;
    boot.kernelPackages = pkgs.linuxPackages // {
        virtualbox = pkgs.linuxPackages.virtualbox.override {
            enableExtensionPack = true;
            pulseSupport = true;
        };
    };
    nixpkgs.config.virtualbox.enableExtensionPack = true;
```
Switch to nixos unstable channel and run
```
nixos-rebuild boot --upgrade
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.09pre110213.01c3847b9c (Hummingbird)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.11

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre111388.00512470ec"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27666
