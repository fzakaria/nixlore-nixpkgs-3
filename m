From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python pyqt5: fails to build since qt5 updates
Date: Mon, 21 Dec 2015 08:17:34 +0000
Message-ID: <11856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11856
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the recent updates of qt5 pyqt5 fails to build.
cc @ttuegel  @iyzsong
The tail of the [log](http://hydra.nixos.org/build/29218973/nixlog/1/raw):
```
{standard input}: Assembler messages:
{standard input}:250403: Warning: end of file not at end of a line; newline inserted
{standard input}:250468: Error: unknown pseudo-op: `.sectio'
g++: internal compiler error: Killed (program cc1plus)
Please submit a full bug report,
with preprocessed source if appropriate.
See <http://gcc.gnu.org/bugs.html> for instructions.
Makefile.WebCore.Target:154091: recipe for target '.obj/inspector/InspectorAllInOne.o' failed
make[2]: *** [.obj/inspector/InspectorAllInOne.o] Error 4
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/tmp/nix-build-qtwebkit-5.4.2.drv-0/qtwebkit-opensource-src-5.4.2/Source/WebCore'
Makefile.WebCore:68: recipe for target 'sub-Target-pri-make_first-ordered' failed
make[1]: *** [sub-Target-pri-make_first-ordered] Error 2
make[1]: Leaving directory '/tmp/nix-build-qtwebkit-5.4.2.drv-0/qtwebkit-opensource-src-5.4.2/Source/WebCore'
Makefile:222: recipe for target 'sub-Source-WebCore-WebCore-pro-make_first-ordered' failed
make: *** [sub-Source-WebCore-WebCore-pro-make_first-ordered] Error 2
builder for ‘/nix/store/if6hsv7369548wxn5v4y9aajfigwja8w-qtwebkit-5.4.2.drv’ failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11856
