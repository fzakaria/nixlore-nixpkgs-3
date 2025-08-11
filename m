From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] toolbox: 0.0.99.3 -> 0.2
Date: Mon, 11 Aug 2025 13:59:21 +0000
Message-ID: <432812.patch.5e2deeab6891@nixpkgs.nixlore.dev>
In-Reply-To: <432812@nixpkgs.nixlore.dev>
References: <432812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432812/commits/5e2deeab689167faf61e4dd991fc4213c2d685c0
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toolbox/package.nix b/pkgs/by-name/to/toolbox/package.nix
index 76841065be3e..0de2130901be 100644
--- a/pkgs/by-name/to/toolbox/package.nix
+++ b/pkgs/by-name/to/toolbox/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "toolbox";
-  version = "0.0.99.3";
+  version = "0.2";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "toolbox";
     rev = finalAttrs.version;
-    hash = "sha256-9HiWgEtaMypLOwXJ6Xg3grLSZOQ4NInZtcvLPV51YO8=";
+    hash = "sha256-0RSnCZQP0KzsrX5L7I8kwCxqTICbpixByQOdq3+pYPY=";
   };
 
   patches = [ ./glibc.patch ];
 
-  vendorHash = "sha256-k79TcC9voQROpJnyZ0RsqxJnBT83W5Z+D+D3HnuQGsI=";
+  vendorHash = "sha256-q7CN9uNxGMNggMyuDmAchQBSOMH+cxiO11qU6W5p3C8=";
 
   postPatch = ''
     substituteInPlace src/cmd/create.go --subst-var-by glibc ${glibc}
