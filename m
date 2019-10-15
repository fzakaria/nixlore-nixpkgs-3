From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builder for '/nix/store/...-b43-firmware-5.100.138.drv' failed with exit code 126
Date: Tue, 15 Oct 2019 20:17:30 +0000
Message-ID: <71206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71206
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Doing `nixos-rebuild`, got:
```
building '/nix/store/c74h6ikm6iiri40f4xx0lnwpsbbix9d1-b43-firmware-5.100.138.drv'...
building '/nix/store/vjf070m2y3grm5xplqnl8y69hjn83igv-b43-firmware-6.30.163.46.drv'...
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh: line 1: source: /nix/store/7skkd4n1kmkl9dmql1219fqwxbjcas81-stdenv-linux/setup: cannot execute binary file
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh: line 1: source: /nix/store/7skkd4n1kmkl9dmql1219fqwxbjcas81-stdenv-linux/setup: cannot execute binary file
builder for '/nix/store/c74h6ikm6iiri40f4xx0lnwpsbbix9d1-b43-firmware-5.100.138.drv' failed with exit code 126
building '/nix/store/x907hkcl0vb5za776n10bxk1g2jv2f4h-client.conf.drv'...
building '/nix/store/3n8rsf4d1nmmg2kysd19smfha6aakbwg-container-init.drv'...
cannot build derivation '/nix/store/lhp9clw4wx4vqllsdpqvmfjxmzpi3pl0-firmware.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z642qazcjlf2c4ra173ciw6i2w417lg7-nixos-system-usb-nixos-19.09.809.5000b1478a1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z642qazcjlf2c4ra173ciw6i2w417lg7-nixos-system-usb-nixos-19.09.809.5000b1478a1.drv' failed
```


**To Reproduce**
Today i get it each time i try `nixos-rebuild`.

**Expected behavior**
Should work.

**Additional context**
This is with a standalone NixOS 19.09 on a USB flash drive.

**Metadata**
```console
# nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.09.735.8d0dc8d737c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.809.5000b1478a1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71206
