From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 14.3.1 -> 14.3.7
Date: Sun, 27 Dec 2026 14:16:03 +0000
Message-ID: <608068.patch.a264cfcbc9b7@nixpkgs.nixlore.dev>
In-Reply-To: <608068@nixpkgs.nixlore.dev>
References: <608068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608068/commits/a264cfcbc9b7fb7c8d24038e970668a967746b0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/deps.json   | 32 ++++++----------------------
 pkgs/by-name/li/libation/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/li/libation/deps.json b/pkgs/by-name/li/libation/deps.json
index e551754df9fb..ca2579238bb0 100644
--- a/pkgs/by-name/li/libation/deps.json
+++ b/pkgs/by-name/li/libation/deps.json
@@ -1,18 +1,18 @@
 [
   {
     "pname": "AAXClean",
-    "version": "3.1.1",
-    "hash": "sha256-eXFp6HTevqjFWcMwKBHt2iWCF94ifP6TSRj2QyYmP30="
+    "version": "3.3.2",
+    "hash": "sha256-DQ4ASYVNm651T3NJ9hYcFbcrpdJpa1yGA8Pqz7s7JKY="
   },
   {
     "pname": "AAXClean.Codecs",
-    "version": "3.1.1",
-    "hash": "sha256-c5SD9PeybB3Z8mvZH9lsCTj6/6XQ6i6FIYu70hX8t+I="
+    "version": "3.3.2",
+    "hash": "sha256-7yHqI78AlkguFhR9YCqfctPWTW5gUJY6o2fEDqju3xk="
   },
   {
     "pname": "AudibleApi",
-    "version": "14.2.1",
-    "hash": "sha256-afjx+qpoKCAIVg/KozyxEuEBi6gTn640GEKCyfml7rw="
+    "version": "14.2.2",
+    "hash": "sha256-x8vqQd5J62E65NjxmE4uGQNwT/hWoOxes8IdTYdh5RI="
   },
   {
     "pname": "Avalonia",
@@ -219,11 +219,6 @@
     "version": "18.0.2",
     "hash": "sha256-fO31KAdDs2J0RUYD1ov9UB3ucsbALan7K0YdWW+yg7A="
   },
-  {
-    "pname": "Microsoft.Build.Tasks.Git",
-    "version": "10.0.403",
-    "hash": "sha256-nSGnEen86Ws06MAvEAabxmo4HYSikS5loU3JxBETXik="
-  },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
     "version": "3.11.0",
@@ -574,16 +569,6 @@
     "version": "3.0.1",
     "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
   },
-  {
-    "pname": "Microsoft.SourceLink.Common",
-    "version": "10.0.403",
-    "hash": "sha256-6Z166kAgQtBPqklxcJcY6/JWQGtMWfcAyxyKc5hZxqI="
-  },
-  {
-    "pname": "Microsoft.SourceLink.GitHub",
-    "version": "10.0.403",
-    "hash": "sha256-nDJS+MvhVHv4wSt8Zae8KJhbqy1Zj/l8E+AQTCLYDNU="
-  },
   {
     "pname": "Microsoft.VisualStudio.SolutionPersistence",
     "version": "1.0.52",
@@ -859,11 +844,6 @@
     "version": "11.0.1",
     "hash": "sha256-Jjae0vsSbBY87OyFdcziRDpfwdUJmkowmq/RtBKSumo="
   },
-  {
-    "pname": "System.IO.Hashing",
-    "version": "10.0.14",
-    "hash": "sha256-hpF7r7Y0xNBt1/B8X3RRQf6iIPZOE+dldoDoHaxo+UE="
-  },
   {
     "pname": "System.IO.Packaging",
     "version": "8.0.1",
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 9122ec942402..4c49446f6cb0 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -17,13 +17,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "14.3.1";
+  version = "14.3.7";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     tag = "v${version}";
-    hash = "sha256-hbVfGwtrU37eLq5pBa4CVE1KN0KeE0XXyu67LLlfFAY=";
+    hash = "sha256-lO7TkX9c2Qj7f324PmZ70VI/dcKeuznMUJldEsGbj3I=";
   };
 
   sourceRoot = "${src.name}/Source";
