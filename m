From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] openssh: add updateScript, link changelog to release
Date: Thu, 31 Dec 2026 11:25:58 +0000
Message-ID: <609787.patch.57109de3371b@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/57109de3371b3bfa07e2f7df22b3ed83b95d252d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openssh/generic.nix | 9 ++++++---
 pkgs/by-name/op/openssh/package.nix | 8 ++++++++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index 8c21d8e3b1c4..f4a17b7d0ecd 100644
--- a/pkgs/by-name/op/openssh/generic.nix
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -6,7 +6,8 @@
   extraPatches ? _: [ ],
   extraConfigureFlags ? [ ],
   maintainers ? _: [ ],
-}:
+  extraPassthru ? _: { },
+}@args:
 
 {
   lib,
@@ -58,6 +59,7 @@ assert withFIDO -> withSecurityKey;
 
 stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
+  pos = builtins.unsafeGetAttrPos "version" args;
 
   src = fetchurl {
     url = "mirror://openbsd/OpenSSH/portable/openssh-${finalAttrs.version}.tar.gz";
@@ -302,14 +304,15 @@ stdenv.mkDerivation (finalAttrs: {
           doCheck = true;
         });
       };
-  };
+  }
+  // extraPassthru pkgs;
 
   __structuredAttrs = true;
 
   meta = {
     description = "Implementation of the SSH protocol${extraDesc}";
     homepage = "https://www.openssh.com/";
-    changelog = "https://www.openssh.com/releasenotes.html";
+    changelog = "https://www.openssh.com/releasenotes.html#${finalAttrs.version}";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = maintainers lib;
diff --git a/pkgs/by-name/op/openssh/package.nix b/pkgs/by-name/op/openssh/package.nix
index e20aa198a34e..6468f067c57a 100644
--- a/pkgs/by-name/op/openssh/package.nix
+++ b/pkgs/by-name/op/openssh/package.nix
@@ -3,6 +3,14 @@ import ./generic.nix {
   version = "10.7p2";
   hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
 
+  extraPassthru = pkgs: {
+    updateScript = pkgs.directoryListingUpdater {
+      pname = "openssh";
+      url = "https://cdn.openbsd.org/pub/OpenBSD/OpenSSH/portable/";
+      extraRegex = "[\\d.]+p\\d+"; # Skip openssh-*-vs-openbsd.diff.gz
+    };
+  };
+
   maintainers =
     lib: with lib.maintainers; [
       das_j
