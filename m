From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buku-with-server: add alias, disable failing test
Date: Mon, 28 Dec 2026 10:16:14 +0000
Message-ID: <608405.patch.4f54c1cabb00@nixpkgs.nixlore.dev>
In-Reply-To: <608405@nixpkgs.nixlore.dev>
References: <608405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608405/commits/4f54c1cabb00b4b12c57a06ea149ffac8fe99a88
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an alias with the server enabled cuz I'm sick and tired by this
thing constantly breaking. Well, it'll still break just as much, but
this way maybe someone else might notice. Hope this is OK.
A test needs to be disabled due to changes in flask-admin 2.1.0.
---
 pkgs/by-name/bu/buku/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix  | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/by-name/bu/buku/package.nix b/pkgs/by-name/bu/buku/package.nix
index f1f42ca80a7d..3ce882204614 100644
--- a/pkgs/by-name/bu/buku/package.nix
+++ b/pkgs/by-name/bu/buku/package.nix
@@ -42,6 +42,10 @@ buildPythonApplication (finalAttrs: {
 
   # 5.1.1 has version in dist-info as 5.1
   dontCheckPythonMetadata = true;
+  disabledTests = [
+    # As of 5.1.1 this test is incompatible with flask-admin >=2.1
+    "test_create_redirect"
+  ];
 
   nativeCheckInputs = [
     hypothesis
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3904b9c28fa0..faf4edbcc150 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -314,6 +314,10 @@ with pkgs;
 
   buildLakePackage = callPackage ../build-support/lake { };
 
+  buku-with-server = buku.override {
+    withServer = true;
+  };
+
   cameractrls-gtk4 = cameractrls.override { withGtk = 4; };
 
   cameractrls-gtk3 = cameractrls.override { withGtk = 3; };
