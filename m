From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qemu cannot build on macOS due to case insensitive filenames
Date: Fri, 15 Dec 2017 06:33:28 +0000
Message-ID: <32701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32701
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symptom:
```
$ nix-build '<nixpkgs-next>' -A qemu
these derivations will be built:
  /nix/store/15nva20ix2444sxpd868hf07waz7mz34-qemu-2.10.1.drv
building path(s) ‘/nix/store/6hl1k17kzzb2x85bzwmz7a5jqh79hbyd-qemu-2.10.1’
unpacking sources
unpacking source archive /nix/store/1q6b9pz9g0qb5lp5jakxd3q3yi3agm7a-qemu-2.10.1.tar.bz2
tar: qemu-2.10.1/roms/u-boot/scripts/Kconfig: Cannot open: File exists
tar: Exiting with failure status due to previous errors
```
This started happening a few months ago because there is a directory named `kconfig` under scripts as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32701
