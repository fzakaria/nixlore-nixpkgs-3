From: "Christian Harke" <christian@harke.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linuxPackages.hid-fanatecff: remove unused variable
Date: Fri, 04 Dec 2026 23:24:01 +0000
Message-ID: <597714.patch.2be6438fc98e@nixpkgs.nixlore.dev>
In-Reply-To: <597714@nixpkgs.nixlore.dev>
References: <597714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597714/commits/2be6438fc98e17764de3d10a325c27f27a4682c2
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-fanatecff/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index a569d867607f..adfaa6f52ba2 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -9,9 +9,6 @@
   nix-update-script,
 }:
 
-let
-  moduleDir = "lib/modules/${kernel.modDirVersion}/kernel/drivers/hid";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hid-fanatecff";
   version = "0.3.2";
