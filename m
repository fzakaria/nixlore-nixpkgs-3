From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "postfix-tlspol: 1.16.0 -> 1.17.1"
Date: Sun, 27 Dec 2026 11:51:58 +0000
Message-ID: <608017.patch.a3919e286972@nixpkgs.nixlore.dev>
In-Reply-To: <608017@nixpkgs.nixlore.dev>
References: <608017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608017/commits/a3919e286972e2a32e22de6b5785f11ef8ec19a7
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 150427b20cd1653841e60268a79ed16e2900e923.
---
 pkgs/by-name/po/postfix-tlspol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index ba0c92d973f3..33db9aff949f 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "postfix-tlspol";
-  version = "1.17.1";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "Zuplu";
     repo = "postfix-tlspol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ml8RXXsgw01aXC+ZlAfNVvbj9ZMBphgBZbO84lsxjhw=";
+    hash = "sha256-afGhn8QuZxDuk3KknUVoaJwidZMs85inKwtUU50F20c=";
   };
 
   vendorHash = null;
