From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixopsUnstable: don't depend on external URLs
Date: Mon, 20 Nov 2017 18:31:01 +0000
Message-ID: <31869.patch.96b243be4344@nixpkgs.nixlore.dev>
In-Reply-To: <31869@nixpkgs.nixlore.dev>
References: <31869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31869/commits/96b243be43440b2bef1af4f1ee85f414b8b4f0fc
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of downloading a tarball from https://static.domenkozar.com we
build the tarball ourself by downloading nixops's source code from
GitHub and importing the release.nix file.
---
 .../package-management/nixops/unstable.nix    | 47 +++++++++++++++----
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/package-management/nixops/unstable.nix b/pkgs/tools/package-management/nixops/unstable.nix
index 681cc3d883c8..8230fdb21c7c 100644
--- a/pkgs/tools/package-management/nixops/unstable.nix
+++ b/pkgs/tools/package-management/nixops/unstable.nix
@@ -1,10 +1,39 @@
-{ callPackage, fetchurl }:
-
-callPackage ./generic.nix (rec {
-  version = "2017-05-22";
-  src = fetchurl {
-    # Sadly hydra doesn't offer download links
-    url = "https://static.domenkozar.com/nixops-1.5.1pre2169_8f4a67c.tar.bz2";
-    sha256 = "0rma5npgkhlknmvm8z0ps54dsr07za1f32p6d6na3nis784h0slw";
+{ callPackage, lib, path, fetchFromGitHub }:
+
+let
+  rev = "92034401b5291070a93ede030e718bb82b5e6da4";
+
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo  = "nixops";
+    inherit rev;
+    sha256 = "139mmf8ag392w5mn419k7ajp3pgcz6q349n7vm7gsp3g4sck2jjn";
+  };
+
+  nixopsSrc = {
+    outPath = src;
+    revCount = 0;
+    shortRev = lib.substring 0 6 rev;
+    inherit rev;
+  };
+
+  officialRelease = false;
+
+  release = import (src + "/release.nix") {
+    inherit nixopsSrc;
+    inherit officialRelease;
+    nixpkgs = path;
   };
-})
+
+  version = "1.6" + (
+    if officialRelease
+    then ""
+    else "pre${toString nixopsSrc.revCount}_${nixopsSrc.shortRev}"
+  );
+
+  releaseName = "nixops-${version}";
+
+in callPackage ./generic.nix {
+  inherit version;
+  src = release.tarball + "/tarballs/${releaseName}.tar.bz2";
+}
