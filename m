From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-watcher-afk: support darwin
Date: Sat, 02 Jan 2027 03:40:56 +0000
Message-ID: <610417.patch.0865cd52cf62@nixpkgs.nixlore.dev>
In-Reply-To: <610417@nixpkgs.nixlore.dev>
References: <610417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610417/commits/0865cd52cf62d31ef2d5a64cfd77f764b2a35acc
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses pyobjc-framework-Quartz for idle time on macOS and
only needs python-xlib on Linux.
---
 pkgs/applications/office/activitywatch/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index a8b1e711010b..d41ac8c40f60 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   makeWrapper,
@@ -37,11 +38,14 @@ rec {
     pyproject = true;
     build-system = [ python3Packages.poetry-core ];
 
-    dependencies = with python3Packages; [
-      aw-client
-      python-xlib
-      pynput
-    ];
+    dependencies =
+      with python3Packages;
+      [
+        aw-client
+        pynput
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ python-xlib ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ pyobjc-framework-Quartz ];
 
     pythonRelaxDeps = [
       "python-xlib"
