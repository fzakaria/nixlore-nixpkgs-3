From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enabling texture floats in Mesa
Date: Mon, 20 Mar 2017 09:11:42 +0000
Message-ID: <24116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24116
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The GL_ARB_texture_floats OpenGL extension is disabled by default in Mesa due to patent concern (US  #6,650,327). Without texture floats the radeonsi drived is severely limited (OpenGL 2.1 vs 4.5).
It can be enabled with `mesa_noglu.override { enableTextureFloats = true; }` but this requires a significant amount of compiling on every update.

Other distros are already building mesa with it: [arch linux](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/mesa#n75) and [debian](https://anonscm.debian.org/cgit/pkg-xorg/lib/mesa.git/tree/debian/rules#n126) for example.
Can we enable it as well? What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24116
