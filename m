From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: mozilla.cfg: only add comment about usesNixExtensions when it is enabled
Date: Thu, 31 Dec 2026 14:40:08 +0000
Message-ID: <609848.patch.562953c62a46@nixpkgs.nixlore.dev>
In-Reply-To: <609848@nixpkgs.nixlore.dev>
References: <609848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609848/commits/562953c62a46ea5f3c0bec1bbe452ecb09774b1a
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/wrapper.nix          | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a8c04f9f89e1..1dcaa0e2e73f 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -206,11 +206,13 @@ let
       mozillaCfg = ''
         // First line must be a comment
 
-        // Disables addon signature checking
-        // to be able to install addons that do not have an extid
-        // Security is maintained because only user whitelisted addons
-        // with a checksum can be installed
-        ${lib.optionalString usesNixExtensions ''lockPref("xpinstall.signatures.required", false);''}
+        ${lib.optionalString usesNixExtensions ''
+          // Disables addon signature checking
+          // to be able to install addons that do not have an extid
+          // Security is maintained because only user whitelisted addons
+          // with a checksum can be installed
+          lockPref("xpinstall.signatures.required", false);
+        ''}
       '';
 
       #############################
