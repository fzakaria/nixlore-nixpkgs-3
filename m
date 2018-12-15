From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [bluezFull] add bluezFull package that enables all plugins
Date: Sat, 15 Dec 2018 06:04:11 +0000
Message-ID: <52168.patch.1cd8c81d50b9@nixpkgs.nixlore.dev>
In-Reply-To: <52168@nixpkgs.nixlore.dev>
References: <52168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52168/commits/1cd8c81d50b92ac3c97d7e93d97b0bfd17811df5
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the top-level `bluezFull` package.  This `bluezFull`
package enables all the plugins provided by the `bluez` package.
---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e392af3f650..b930b0e0d260 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14195,6 +14195,12 @@ in
 
   bluez = bluez5;
 
+  bluezFull = bluez.override {
+    enableWiimote = true;
+    enableMidi = true;
+    enableSixaxis = true;
+  };
+
   inherit (python3Packages) bedup;
 
   bridge-utils = callPackage ../os-specific/linux/bridge-utils { };
