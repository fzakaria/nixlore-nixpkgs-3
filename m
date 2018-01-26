From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixUnstable use a newer aws-sdk-cpp
Date: Fri, 26 Jan 2018 13:59:57 +0000
Message-ID: <34292.patch.c6d7639fef17@nixpkgs.nixlore.dev>
In-Reply-To: <34292@nixpkgs.nixlore.dev>
References: <34292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34292/commits/c6d7639fef17d13763c3c9bf084414690acf361a
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index d67aebb52360..cb621c9e22e3 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -9,6 +9,19 @@
 }:
 
 let
+  # We want the new fixed S3 retry behavior for nixUnstable, but it's a breaking
+  # change so we don't want to update the top-level package.
+  aws-sdk-cpp-1_3 = aws-sdk-cpp.overrideAttrs (_: rec {
+    name = "aws-sdk-cpp-${version}";
+    version = "1.3.22";
+
+    src = fetchFromGitHub {
+      owner = "awslabs";
+      repo = "aws-sdk-cpp";
+      rev = version;
+      sha256 = "0sdgy8kqhxnw7n0sw4m3p3ay7yic3rhad5ab8m5lbx61ad9bq3c2";
+    };
+  });
 
   sh = busybox.override {
     useMusl = true;
@@ -42,7 +55,7 @@ let
       ++ lib.optionals fromGit [ brotli ] # Since 1.12
       ++ lib.optional stdenv.isLinux libseccomp
       ++ lib.optional ((stdenv.isLinux || stdenv.isDarwin) && is112)
-          (aws-sdk-cpp.override {
+          (aws-sdk-cpp-1_3.override {
             apis = ["s3"];
             customMemoryManagement = false;
           });
