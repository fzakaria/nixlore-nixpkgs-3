From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: planner: use python3
Date: Tue, 03 Dec 2019 23:36:52 +0000
Message-ID: <74949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Expression: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/planner/default.nix

Debian has some downstream patches that switch it to python3 and gobject-introspection.
The patches can be found in the original debian archive
* http://deb.debian.org/debian/pool/main/p/planner/planner_0.14.6-8.debian.tar.xz
* https://packages.debian.org/unstable/source/planner

Here's the descriptions of the main patch.
```
Port to Python 3 / PyGI.
Switch to PyGI as PyGTK supports only Python 2.  OTOH, GTK 2.x does
not fully support introspection so this patch is kinda of a hack.
Hence, not forwarded upstream as it's likely to be rejected.
Author: Yavor Doganov <yavor@gnu.org>
Bug-Debian: https://bugs.debian.org/937299
```
And there's several others that drop uses of deprecated dependencies.

They have no plans to forward a lot of these patches, and they even mention this in the previous patch I mentioned.

cc @rasendubi @amiloradovsky

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74949
