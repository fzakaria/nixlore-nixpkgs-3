From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dpkg: just use one substituteInPlace call
Date: Fri, 27 Oct 2017 04:26:12 +0000
Message-ID: <30854.patch.c40a24530de9@nixpkgs.nixlore.dev>
In-Reply-To: <30854@nixpkgs.nixlore.dev>
References: <30854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30854/commits/c40a24530de9dce405c8efa800a6155c4abebf03
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/dpkg/default.nix | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
index e97d21266b29..63431e29facb 100644
--- a/pkgs/tools/package-management/dpkg/default.nix
+++ b/pkgs/tools/package-management/dpkg/default.nix
@@ -35,18 +35,18 @@ stdenv.mkDerivation rec {
     patchShebangs .
 
     # Dpkg commands sometimes calls out to shell commands
-    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-deb"' \"$out/bin/dpkg-deb\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-split"' \"$out/bin/dpkg-split\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-query"' \"$out/bin/dpkg-query\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-divert"' \"$out/bin/dpkg-divert\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-statoverride"' \"$out/bin/dpkg-statoverride\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg-trigger"' \"$out/bin/dpkg-trigger\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"dpkg"' \"$out/bin/dpkg\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"debsig-verify"' \"$out/bin/debsig-verify\"
-
-    substituteInPlace lib/dpkg/dpkg.h --replace '"rm"' \"${coreutils}/bin/rm\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"cat"' \"${coreutils}/bin/cat\"
-    substituteInPlace lib/dpkg/dpkg.h --replace '"diff"' \"${coreutils}/bin/diff\"
+    substituteInPlace lib/dpkg/dpkg.h \
+       --replace '"dpkg-deb"' \"$out/bin/dpkg-deb\" \
+       --replace '"dpkg-split"' \"$out/bin/dpkg-split\" \
+       --replace '"dpkg-query"' \"$out/bin/dpkg-query\" \
+       --replace '"dpkg-divert"' \"$out/bin/dpkg-divert\" \
+       --replace '"dpkg-statoverride"' \"$out/bin/dpkg-statoverride\" \
+       --replace '"dpkg-trigger"' \"$out/bin/dpkg-trigger\" \
+       --replace '"dpkg"' \"$out/bin/dpkg\" \
+       --replace '"debsig-verify"' \"$out/bin/debsig-verify\" \
+       --replace '"rm"' \"${coreutils}/bin/rm\" \
+       --replace '"cat"' \"${coreutils}/bin/cat\" \
+       --replace '"diff"' \"${coreutils}/bin/diff\"
   '';
 
   buildInputs = [ perl zlib bzip2 xz ];
