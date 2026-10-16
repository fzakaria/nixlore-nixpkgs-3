From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/test/bulwark: add test plugin
Date: Fri, 16 Oct 2026 17:47:17 +0000
Message-ID: <574920.patch.fc8de115a77f@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/fc8de115a77f16d61d2ed6cef854287bdfd22a88
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174717.4hrNkewzCAvTyqdFEbcX9IQpWhww_BjrqebuCVA7Gvg@z>

---
 nixos/tests/bulwark.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
index e78fa3203d04..91ad2c844fe6 100644
--- a/nixos/tests/bulwark.nix
+++ b/nixos/tests/bulwark.nix
@@ -11,6 +11,11 @@
     services.bulwark = {
       enable = true;
       settings.allowCustomJmapEndpoint = true;
+      plugins = with pkgs.bulwark-plugins; [
+        {
+          package = external-link-warning;
+        }
+      ];
     };
   };
 
