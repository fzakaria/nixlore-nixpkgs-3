From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postsrsd: 2.4.1 -> 2.4.2
Date: Mon, 21 Dec 2026 13:50:56 +0000
Message-ID: <605548.patch.9ed23beac382@nixpkgs.nixlore.dev>
In-Reply-To: <605548@nixpkgs.nixlore.dev>
References: <605548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605548/commits/9ed23beac382fdfe66d6119552fd9392f0f820c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/roehling/postsrsd/blob/2.4.2/CHANGELOG.rst

(cherry picked from commit 0ac05ed099be00b4b914522e685b21ba0ad6d6e4)
---
 nixos/modules/services/mail/postsrsd.nix | 2 +-
 pkgs/by-name/po/postsrsd/package.nix     | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
index ee18180e5a65..74c26ce41a9e 100644
--- a/nixos/modules/services/mail/postsrsd.nix
+++ b/nixos/modules/services/mail/postsrsd.nix
@@ -379,7 +379,7 @@ in
           ProtectKernelModules = true;
           ProtectKernelTunables = true;
           ProtectSystem = "strict";
-          ProtectProc = "noaccess";
+          ProtectProc = "invisible";
           ProcSubset = "pid";
           RemoveIPC = true;
           RestrictAddressFamilies =
diff --git a/pkgs/by-name/po/postsrsd/package.nix b/pkgs/by-name/po/postsrsd/package.nix
index e740efb8144f..dde350cd5791 100644
--- a/pkgs/by-name/po/postsrsd/package.nix
+++ b/pkgs/by-name/po/postsrsd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "postsrsd";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "roehling";
     repo = "postsrsd";
     tag = finalAttrs.version;
-    hash = "sha256-wSBTV79lJ4VDUKCGIG1uJm/P3QlviL6zESvo72EA/mw=";
+    hash = "sha256-2gWuIEisHDBp7tMn44Y0hFCFnjHsbNhAD7fkH4feMEA=";
   };
 
   cmakeFlags = [
