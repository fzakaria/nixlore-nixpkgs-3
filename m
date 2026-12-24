From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wsdd: add wsdd-discovery to passthru.tests
Date: Thu, 24 Dec 2026 17:54:01 +0000
Message-ID: <606983.patch.615f8e121910@nixpkgs.nixlore.dev>
In-Reply-To: <606983@nixpkgs.nixlore.dev>
References: <606983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606983/commits/615f8e121910dd78f5a382fa022eec200a721a94
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsdd/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ws/wsdd/package.nix b/pkgs/by-name/ws/wsdd/package.nix
index b8b572169452..77f4b069a462 100644
--- a/pkgs/by-name/ws/wsdd/package.nix
+++ b/pkgs/by-name/ws/wsdd/package.nix
@@ -38,7 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests.samba-wsdd = nixosTests.samba-wsdd;
+    tests = {
+      inherit (nixosTests) samba-wsdd wsdd-discovery;
+    };
   };
 
   meta = {
