From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender fails to build on master
Date: Sat, 22 Dec 2018 06:09:53 +0000
Message-ID: <52659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52659
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Blender has been broken on master by https://github.com/NixOS/nixpkgs/commit/bf53bea9e492cc995b0f3c2ea3405f5aa558f1e9.

## Solutions
There's [patches](https://developer.blender.org/T58568) upstream to fix this, but we can't keep blender at a stable release to apply them.

So we could build blender at a more unstable version and apply them.
This is a thing [Arch Linux](https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/blender#n5) has to do regularly because of their rolling dependencies.

Or we could revert  https://github.com/NixOS/nixpkgs/commit/bf53bea9e492cc995b0f3c2ea3405f5aa558f1e9 which would be easy.

### Steps to reproduce
1. Try to build blender
2. Be sad because it's broken :cry:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52659
