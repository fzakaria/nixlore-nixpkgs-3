From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] rancher-compose: set version during build
Date: Thu, 08 Feb 2018 00:16:51 +0000
Message-ID: <34719.patch.9581c176b2be@nixpkgs.nixlore.dev>
In-Reply-To: <34719@nixpkgs.nixlore.dev>
References: <34719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34719/commits/9581c176b2be4c66df5aaff0683e1d3930dbb92c
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/rancher-compose/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/virtualization/rancher-compose/default.nix b/pkgs/applications/virtualization/rancher-compose/default.nix
index 5e2b1cef5d89..5980141d8b9c 100644
--- a/pkgs/applications/virtualization/rancher-compose/default.nix
+++ b/pkgs/applications/virtualization/rancher-compose/default.nix
@@ -13,6 +13,11 @@ let
       inherit sha256;
     };
 
+    buildFlagsArray = ''
+      -ldflags=
+          -X github.com/rancher/rancher-compose/version.VERSION=${version}
+    '';
+
     excludedPackages = "scripts";
 
     meta = with lib; {
