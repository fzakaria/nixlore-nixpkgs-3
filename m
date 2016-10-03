From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] lxqt: init at 0.11
Date: Mon, 03 Oct 2016 22:25:53 +0000
Message-ID: <19212.patch.3b7a6f9c2958@nixpkgs.nixlore.dev>
In-Reply-To: <19212@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212/commits/3b7a6f9c2958fc1ebce03cb4325901872e1a4a2b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/default.nix  | 11 +++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/desktops/lxqt/default.nix

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
new file mode 100644
index 000000000000..61f1c85dc891
--- /dev/null
+++ b/pkgs/desktops/lxqt/default.nix
@@ -0,0 +1,11 @@
+{ pkgs, newScope, fetchFromGitHub }:
+
+let
+  callPackage = newScope self;
+
+  self = rec {
+
+    # For compiling information, see:
+    # - https://github.com/lxde/lxqt/wiki/Building-from-source  
+
+in self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e27f77ad54c8..95ba61ec87fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16053,6 +16053,8 @@ in
 
     in makeOverridable makePackages extra;
 
+  lxqt = recurseIntoAttrs (callPackage ../desktops/lxqt { });
+
   mate = recurseIntoAttrs (callPackage ../desktops/mate {
     callPackage = newScope pkgs.mate;
   });
