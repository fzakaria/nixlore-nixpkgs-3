From: "jys1670" <jys1670@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sing-box: 1.14.8 -> 1.14.12
Date: Mon, 28 Dec 2026 14:11:06 +0000
Message-ID: <608505.patch.94fd31827253@nixpkgs.nixlore.dev>
In-Reply-To: <608505@nixpkgs.nixlore.dev>
References: <608505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608505/commits/94fd31827253e0b880aeadd630da5803da711747
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228141106.tOnfzAqgbEK0kwAB-Bo55lBnGzUd5CmO1fOh8tthJkc@z>

---
 pkgs/by-name/si/sing-box/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 4d226493e15e..dcca45d54f7a 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -19,7 +19,7 @@ assert lib.assertMsg (
 buildGoModule (finalAttrs: {
   pname = "sing-box";
   # NOTE: also update cronet-go
-  version = "1.14.8";
+  version = "1.14.12";
 
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KqJyQ0AlfUpP2MW/9857FY16fcx6SPWeep0zppuJsRo=";
+    hash = "sha256-CcU9GuVO1aWV5kJ7lrA555YpBuV3Zqf0lmMTdj/PZO0=";
   };
 
   # Remove distrusted CA certificates from the embedded root stores.
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
       common/certificate/{mozilla,chrome}.go
   '';
 
-  vendorHash = "sha256-hvqr2E4OeW3fVr22DWKVbNZSaqQeDMi6ABMALTMi1ns=";
+  vendorHash = "sha256-q2vvJn8kZ12ZQW/AcHoLN01EnQ175cHFhtl0Y1DFGYk=";
 
   tags = [
     "with_gvisor"
@@ -53,12 +53,11 @@ buildGoModule (finalAttrs: {
     "with_acme"
     "with_clash_api"
     "with_tailscale"
-    "with_ccm"
-    "with_ocm"
     "with_cloudflared"
     "with_usbip"
     "with_openvpn"
     "with_openconnect"
+    "http2legacy"
     "badlinkname"
     "tfogo_checklinkname0"
   ]
