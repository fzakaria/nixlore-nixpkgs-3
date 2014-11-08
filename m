From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyQwt which installs into PyQt4 but fails because of cyclic dependencies
Date: Sat, 08 Nov 2014 23:22:12 +0000
Message-ID: <4904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4904
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm packaging PyQwt but all my attempts fail so far...
https://github.com/qknight/nixpkgs/commits/brickv-2.1.1

the last thing i came up with was to split PyQwt and PyQt4 installation directories but that fails, see:
https://gist.github.com/qknight/56abc0fcdb59a017395c

**i now assume that PyQwt must be installed into PyQt4 because i'm getting an error similar to the one described here (details see above gist)**:
http://lists.cairographics.org/archives/cairo/2013-May/024334.html

the issue now is that i can't simply use a symlink from PyQt4 to PyQwt because PyQwt depends on PyQt4 while buildtime. however, this creates a cyclic dependency and nix can't evaluate it.

**i need directions how to continue with PyQwt**

thanks in advance!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4904
