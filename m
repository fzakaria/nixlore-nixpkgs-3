From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: enable parallel building
Date: Tue, 21 Jan 2020 23:10:42 +0000
Message-ID: <78219.patch.2f6c23c75d5b@nixpkgs.nixlore.dev>
In-Reply-To: <78219@nixpkgs.nixlore.dev>
References: <78219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78219/commits/2f6c23c75d5b260214bcf3a864227c51e656f638
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 31e699161968..5c858ae2b7f5 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -110,6 +110,8 @@ let
     inherit packageName buildType buildPath;
 
     src = upstream-info.main;
+    # Enable parallel building
+    enableParallelBuilding = true;
 
     nativeBuildInputs = [
       ninja which python2Packages.python perl pkgconfig
