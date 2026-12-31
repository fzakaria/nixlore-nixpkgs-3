From: "Sebastian Kempken" <mail@fuchsrot.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] sublime-merge: add fuchsrot as additional maintainer
Date: Thu, 31 Dec 2026 19:51:40 +0000
Message-ID: <609932.patch.6fd62058c1af@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/6fd62058c1af4b8d0cd0af4f304a1d584ebc9c61
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                              | 5 +++++
 .../applications/version-management/sublime-merge/common.nix | 5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 75a49c3e9fdc..6167dd8c68f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10296,6 +10296,11 @@
     github = "ftsimas";
     githubId = 47324723;
   };
+  fuchsrot = {
+    name = "Sebastian Kempken";
+    github = "fuchsrot";
+    githubId = 11563090;
+  };
   fufexan = {
     email = "fufexan@protonmail.com";
     github = "fufexan";
diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
index c82b02838e55..6da696577873 100644
--- a/pkgs/applications/version-management/sublime-merge/common.nix
+++ b/pkgs/applications/version-management/sublime-merge/common.nix
@@ -210,7 +210,10 @@ stdenv.mkDerivation rec {
     description = "Git client from the makers of Sublime Text";
     homepage = "https://www.sublimemerge.com";
     mainProgram = "sublime_merge";
-    maintainers = with lib.maintainers; [ zookatron ];
+    maintainers = with lib.maintainers; [
+      zookatron
+      fuchsrot
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [
