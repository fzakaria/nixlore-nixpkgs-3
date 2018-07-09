From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unexpected EOF reading a line (new incarnation of old bug)
Date: Mon, 09 Jul 2018 15:18:52 +0000
Message-ID: <43255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43255
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On current nixpkgs unstable, `nix-build -vvvv nixpkgs.pkgsi686Linux.libdvdread_4_9_9` fails with `error: unexpected EOF reading a line` after having successfully built the library and even shrinked the binary outputs. This problem is not specific to `nixpkgs.pkgsi686Linux.libdvdread_4_9_9` (which is a dependency of `nixpkgs.pkgsi686Linux.mplayer`), but pertains to several other derivations as well, for instance `nixpkgs.pkgsi686Linux.gegl_0_4` (required by `nixpkgs.pkgsi686Linux.gimp`). On the other hand, there are many derivations for which there is no problem at all; I'm at a loss deciphering the underlying systematic.

The last couple of debug messages are as follows:

    post-installation fixup
    shrinking RPATHs of ELF executables and libraries in /nix/store/8wdz4w3m0y7wn13dhshv6f9cx801ix1p-libdvdread-4.9.9
    shrinking /nix/store/8wdz4w3m0y7wn13dhshv6f9cx801ix1p-libdvdread-4.9.9/lib/libdvdread.so.4.1.2
    strip is /nix/store/xq302517rp99n1b5p8n4if656pp1d139-binutils-2.30/bin/strip
    stripping (with command strip and flags -S) in /nix/store/8wdz4w3m0y7wn13dhshv6f9cx801ix1p-libdvdread-4.9.9/lib
    patching script interpreter paths in /nix/store/8wdz4w3m0y7wn13dhshv6f9cx801ix1p-libdvdread-4.9.9
    checking for references to /tmp/nix-build-libdvdread-4.9.9.drv-1 in /nix/store/8wdz4w3m0y7wn13dhshv6f9cx801ix1p-libdvdread-4.9.9...
    killing process 28434
    lock released on '/nix/store/8wdz4w3m0y7wn13dhshv6f9cx801ix1p-libdvdread-4.9.9.lock'
    building of '/nix/store/r8xkgbvwkxqvhwj03wg1k3cknnl94l32-libdvdread-4.9.9.drv': goal destroyed
    error: unexpected EOF reading a line

The bug described here previously surfaced with Nix 1.1.12. It was then fixed: https://github.com/NixOS/nixpkgs/issues/29257 Now it seems that the bug has returned.

### Steps to reproduce

Run `nix-build -vvvv nixpkgs.pkgsi686Linux.libdvdread_4_9_9`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.110, Debian GNU/Linux, 7 (wheezy)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(iblech): `"nixpkgs"`
 - nixpkgs: `/home/iblech/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43255
