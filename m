From: "parenthetical" <parenthetical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.prepend fails to find file
Date: Wed, 09 Oct 2019 00:15:23 +0000
Message-ID: <70810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70810
X-GitHub-Login: parenthetical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Including files in the initrd via `boot.initrd.prepend` doesn't seem to work.

**To Reproduce**
I have the following to load a patched DSDT as described in #38352.
```
boot.loader.systemd-boot.enable = true;
boot.initrd.prepend = [ "/boot/s3_fix" ];
...
```
However, `nixos-rebuild --install-bootloader switch` fails with the following:
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/lmb1a0qd52cldg93z507bmbdvlrnk4lm-systemd-boot-builder.py.drv
  /nix/store/s6x7nyln3z9bh5yf0rmxa5bm85smiyak-initrd-linux-5.3.5.drv
  /nix/store/vw677xn4472ql4nwvyp3pdjvipi66m2b-nixos-system-crablet-20.03pre196201.07d4df59626.drv
building '/nix/store/lmb1a0qd52cldg93z507bmbdvlrnk4lm-systemd-boot-builder.py.drv'...
building '/nix/store/s6x7nyln3z9bh5yf0rmxa5bm85smiyak-initrd-linux-5.3.5.drv'...
cat: /boot/s3_fix: No such file or directory
builder for '/nix/store/s6x7nyln3z9bh5yf0rmxa5bm85smiyak-initrd-linux-5.3.5.drv' failed with exit code 1
cannot build derivation '/nix/store/vw677xn4472ql4nwvyp3pdjvipi66m2b-nixos-system-crablet-20.03pre196201.07d4df59626.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vw677xn4472ql4nwvyp3pdjvipi66m2b-nixos-system-crablet-20.03pre196201.07d4df59626.drv' failed
```
The file is there:
```
 $ ls -l /boot/s3_fix 
-rwxr-xr-x 1 root root 166912 Oct  8 23:53 /boot/s3_fix
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.5, NixOS, 20.03pre196201.07d4df59626 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre196201.07d4df59626"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70810
