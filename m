From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] pythonPackages.kitchen: fix evaluation error
Date: Tue, 25 Apr 2017 10:43:32 +0000
Message-ID: <25207.patch.9079676fe1dd@nixpkgs.nixlore.dev>
In-Reply-To: <25207@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207/commits/9079676fe1dda3624b77536200653fb25b541cf2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kitchen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kitchen/default.nix b/pkgs/development/python-modules/kitchen/default.nix
index 6464696ff8f0..895cdedcb6e8 100644
--- a/pkgs/development/python-modules/kitchen/default.nix
+++ b/pkgs/development/python-modules/kitchen/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     description = "Kitchen contains a cornucopia of useful code";
-    license = license.lgpl;
+    license = licenses.lgpl2;
     maintainers = with maintainers; [ mornfall ];
   };
 }
