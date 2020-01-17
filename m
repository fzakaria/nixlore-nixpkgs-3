From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging dracut
Date: Fri, 17 Jan 2020 03:58:19 +0000
Message-ID: <77858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77858
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

dracut enhances the initramfs/initrd. Primarily I was looking for it userspace tools like `lsinitrd`.

Official github repo: https://github.com/dracutdevs/dracut (it might be a kernel mirror, or the kernel might be a mirror of the github, not sure).

Anyway my progress in trying to package this was:

1. Create shell.nix
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
stdenv.mkDerivation rec {
  name = "dracut";
  src = null;
  nativeBuildInputs = [ pkg-config ];
  shellHook = ''
    echo 'Entering ${name}'
  '';
}
```
2. Then run `patchShebangs ./configure` (it has /bin/bash)

3. Then run ./configure

The result is:
```
Package libkmod was not found in the pkg-config search path.
Perhaps you should add the directory containing `libkmod.pc'
to the PKG_CONFIG_PATH environment variable
No package 'libkmod' found
dracut needs pkg-config and libkmod >= 23.
```
I cannot find `libkmod` and I don't know where to even get that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77858
