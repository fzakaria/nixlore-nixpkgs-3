From: "Jon Banafato" <jon@jonafato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperwork: 1.2.1 -> 1.2.2
Date: Sat, 23 Dec 2017 06:19:19 +0000
Message-ID: <33002.patch.c039fbb4bc3e@nixpkgs.nixlore.dev>
In-Reply-To: <33002@nixpkgs.nixlore.dev>
References: <33002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33002/commits/c039fbb4bc3ec40e8bd7957c340b04e09d26aaa2
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paperwork has a new bugfix release.
---
 pkgs/applications/office/paperwork/backend.nix | 4 ++--
 pkgs/applications/office/paperwork/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/paperwork/backend.nix b/pkgs/applications/office/paperwork/backend.nix
index 2e052243a052..9e17d807fb14 100644
--- a/pkgs/applications/office/paperwork/backend.nix
+++ b/pkgs/applications/office/paperwork/backend.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "paperwork-backend";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "openpaperwork";
     repo = "paperwork-backend";
     rev = version;
-    sha256 = "1lrawibm6jnykj1bkrl8196kcxrhndzp7r0brdrb4hs54gql7j5x";
+    sha256 = "1rvf06vphm32601ja1bfkfkfpgjxiv0lh4yxjy31jll0bfnsf7pf";
   };
 
   # Python 2.x is not supported.
diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
index f0592aa0e687..953499c21b91 100644
--- a/pkgs/applications/office/paperwork/default.nix
+++ b/pkgs/applications/office/paperwork/default.nix
@@ -7,13 +7,13 @@
 python3Packages.buildPythonApplication rec {
   name = "paperwork-${version}";
   # Don't forget to also update paperwork-backend when updating this!
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     repo = "paperwork";
     owner = "openpaperwork";
     rev = version;
-    sha256 = "0lqnq74hdjj778j2k0syibwy4i37l8w932gmibs8617s4yi34rxz";
+    sha256 = "1nb5sna2s952xb7c89qccg9qp693pyqj8g7xz16ll16ydfqnzsdk";
   };
 
   # Patch out a few paths that assume that we're using the FHS:
