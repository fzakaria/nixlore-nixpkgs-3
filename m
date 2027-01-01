From: "jys1670" <jys1670@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] sing-box: 1.14.8 -> 1.14.12
Date: Fri, 01 Jan 2027 09:52:46 +0000
Message-ID: <610097.patch.17eeb7f04671@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/17eeb7f04671a67350431d8a77459b4300689a6f
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94fd31827253e0b880aeadd630da5803da711747)
---
 pkgs/by-name/si/sing-box/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index cf7ea0bc75a5..d426e81dc713 100644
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
