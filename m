From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Note for upgrading slic3r-prusa3d
Date: Fri, 16 Feb 2018 21:42:58 +0000
Message-ID: <35059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35059
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference if someone should decide to upgrade slic3r-prusa3d: when upgrading to a version after 1.39.0 (which are currently in beta or alpha), there needs to be a patch applied to use the glib version of a header file instead of the kernel version (which isn't available at that path with nix), i.e. something like
```
prePatch = ''
  sed -i 's|"/usr/include/asm-generic/ioctls.h"|<asm-generic/ioctls.h>|g' xs/src/libslic3r/GCodeSender.cpp
'';
```
I guess upstream had issues with the glib version, but the glib version of ioctls.h on my 17.09 nixos is identical to the one provided by the kernel package, so that the patch above shouldn't change anything.

An updated version of the derivation is in my repo at https://github.com/Moredread/nixos-config/blob/910afd203abd27ba269d96d6c8d0fcebdcef4470/home/pkgs/slic3r-prusa3d.nix

@thorstenweber83 as a maintainer that should be interesting for you :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35059
