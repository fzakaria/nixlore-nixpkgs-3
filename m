From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase: Creates stray dir in nix-shell
Date: Tue, 08 Dec 2015 13:32:23 +0000
Message-ID: <11552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11552
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt-test.nix`:
``` nix
with (import <nixpkgs> {});

stdenv.mkDerivation {
  name = "qttest";
  buildInputs = [pkgs.qt5.base];
}
```
```
> mkdir tmp && cd tmp
> nix-shell ../qt-test.nix
qmake: File exists
shell> ls
qmake-qttest
^D
> ls
qmake-qttest
> nix-shell ../qt-test.nix 
cp: cannot create regular file ‘/home/<user>/nixpkgs/tmp/qmake-qttest/bin/qmake’: Permission denied
```
It creates a stateful directory in the _current working dir_ and fails to delete it, causing a second evocation to completely fail. Joy.
The created directory is named `qmake-${name}`.

cc @qknight @ttuegel (no idea who bbenoist is)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11552
