From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rebuild fails due to initrd-kmod-blacklist-ubuntu
Date: Mon, 02 Mar 2015 15:47:55 +0000
Message-ID: <6628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6628
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do (on the unstable channel, as shown):

```
$ sudo nixos-rebuild switch --upgrade                                                                                                                                                                                                                  
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.05pre58357.a869c83/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/ysfkz0y6n2fd7gah8jam5qlxz2lzqfhm-initrd-kmod-blacklist-ubuntu.drv
  /nix/store/h5n99dfr64cwwx9038ihsddm7mylr346-initrd.drv
  /nix/store/bns0am3cbx7n54h756885qp2f6nqb85c-nixos-15.05pre58357.a869c83.drv
building path(s) ‘/nix/store/26c82i34fhqqri4y4vkhcxnvbbqd5090-initrd-kmod-blacklist-ubuntu’
builder for ‘/nix/store/ysfkz0y6n2fd7gah8jam5qlxz2lzqfhm-initrd-kmod-blacklist-ubuntu.drv’ failed to produce output path ‘/nix/store/26c82i34fhqqri4y4vkhcxnvbbqd5090-initrd-kmod-blacklist-ubuntu’
cannot build derivation ‘/nix/store/h5n99dfr64cwwx9038ihsddm7mylr346-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bns0am3cbx7n54h756885qp2f6nqb85c-nixos-15.05pre58357.a869c83.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bns0am3cbx7n54h756885qp2f6nqb85c-nixos-15.05pre58357.a869c83.drv’ failed
```

Building kmod-blacklist-ubuntu works though:

```
$ sudo nix-build -A kmod-blacklist-ubuntu
/nix/store/dvffw1xkjs8vznzvjpcjpsi6rz3d2j1q-kmod-blacklist-3ubuntu1
```

Running `nixos-rebuild --verbose switch` does not give more helpful output, nor does `nixos-rebuild --show-trace switch`

Any suggestions?

PS: There are the following references to initrd:

```
$ grep -r initrd -A4
hardware-configuration.nix:  boot.initrd.availableKernelModules = [ "ehci_pci" "ahci" "xhci_hcd" "usb_storage" "usbhid" ];
hardware-configuration.nix:  boot.initrd.luks.devices = [ ];
hardware-configuration.nix-  boot.kernelModules =
hardware-configuration.nix-  [ "kvm-intel"
hardware-configuration.nix-    "wl"
hardware-configuration.nix-  ];
--
custom-hardware-configuration.nix:  boot.initrd.luks.devices =
custom-hardware-configuration.nix-  [ { device = "[snip: device]"; name = "[snip: name]"; }
custom-hardware-configuration.nix-  ];
custom-hardware-configuration.nix-
custom-hardware-configuration.nix-  environment.systemPackages = with pkgs;
--
custom-hardware-configuration.nix:  boot.initrd.postMountCommands =
custom-hardware-configuration.nix-  ''
custom-hardware-configuration.nix-  cryptsetup luksOpen --key-file [snip: key-file] [snip: device] [snip: name];
custom-hardware-configuration.nix-  cryptsetup luksOpen --key-file [snip: key-file] [snip: device] [snip: name];
custom-hardware-configuration.nix-  '';
```

I have not yet tried doing a clean install from live-cd, but end of term is in two weeks time, then I can if you think it would be helpful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6628
