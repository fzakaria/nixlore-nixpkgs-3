From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Mark various versions of firefox and derivatives as vulnerable
Date: Thu, 09 Jan 2020 21:36:51 +0000
Message-ID: <77398.patch.3a9c1f95b567@nixpkgs.nixlore.dev>
In-Reply-To: <77398@nixpkgs.nixlore.dev>
References: <77398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77398/commits/3a9c1f95b5672deeb63c4af3a465138828cd8a98
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly because of

https://www.mozilla.org/en-US/security/advisories/mfsa2020-03/

but there are also other older and unsupported packages.
---
 .../networking/browsers/firefox-bin/default.nix          | 4 ++++
 .../networking/browsers/firefox/packages.nix             | 9 +++++++++
 .../browsers/tor-browser-bundle-bin/default.nix          | 1 +
 .../networking/browsers/tor-browser-bundle/default.nix   | 1 +
 4 files changed, 15 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index fab98ad2e2b5..5d113e98556a 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -207,5 +207,9 @@ stdenv.mkDerivation {
     };
     platforms = builtins.attrNames mozillaPlatforms;
     maintainers = with maintainers; [ garbas ];
+    knownVulnerabilities = optionals (
+      versionAtLeast "68.4.1" (removeSuffix "esr" version)
+      || versionAtLeast "72.0.1" version
+    ) [ "CVE-2019-17026" "https://www.mozilla.org/en-US/security/advisories/mfsa2020-03/" ] ;
   };
 }
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 5a448bb4dc13..6ec79acc49b5 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -26,6 +26,7 @@ rec {
       maintainers = with lib.maintainers; [ eelco andir ];
       platforms = lib.platforms.unix;
       license = lib.licenses.mpl20;
+      knownVulnerabilities = [ "CVE-2019-17026" "https://www.mozilla.org/en-US/security/advisories/mfsa2020-03/" ];
     };
     updateScript = callPackage ./update.nix {
       attrPath = "firefox-unwrapped";
@@ -82,6 +83,7 @@ rec {
 
     meta = firefox.meta // {
       description = "A web browser built from Firefox Extended Support Release source tree";
+      knownVulnerabilities = [ "Support ended in September 2019." ];
     };
     updateScript = callPackage ./update.nix {
       attrPath = "firefox-esr-60-unwrapped";
@@ -104,6 +106,7 @@ rec {
 
     meta = firefox.meta // {
       description = "A web browser built from Firefox Extended Support Release source tree";
+      knownVulnerabilities = [ "CVE-2019-17026" "https://www.mozilla.org/en-US/security/advisories/mfsa2020-03/" ];
     };
     updateScript = callPackage ./update.nix {
       attrPath = "firefox-esr-68-unwrapped";
@@ -166,6 +169,8 @@ in rec {
     patches = [
       ./no-buildconfig.patch
     ];
+
+    meta.knownVulnerabilities = [ "Support ended in September 2019." ];
   };
 
   # Similarly to firefox-esr-52 above.
@@ -253,6 +258,8 @@ in rec {
       rev   = "95bb92d552876a1f4260edf68fda5faa3eb36ad8";
       sha256 = "1ykn3yg4s36g2cpzxbz7s995c33ij8kgyvghx38z4i8siaqxdddy";
     };
+
+    meta.knownVulnerabilities = [ "Support ended in August 2018." ];
   }).override {
     gtk3Support = false;
   };
@@ -269,6 +276,8 @@ in rec {
       rev   = "0489ae3158cd8c0e16c2e78b94083d8cbf0209dc";
       sha256 = "0y5s7d8pg8ak990dp8d801j9823igaibfhv9hsa79nib5yllifzs";
     };
+
+    meta.knownVulnerabilities = [ "Support ended in September 2019." ];
   };
 
   tor-browser = tor-browser-8-5;
diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index d388a4bede4a..5b8aa0e7c2ee 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -397,5 +397,6 @@ stdenv.mkDerivation rec {
     # the compound is "libre" in a strict sense (some components place certain
     # restrictions on redistribution), it's free enough for our purposes.
     license = licenses.free;
+    knownVulnerabilities = [ "Support ended in September 2019." ];
   };
 }
diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix
index 2c6940e037cd..62e019cf1166 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix
@@ -343,5 +343,6 @@ stdenv.mkDerivation rec {
     inherit (tor-browser-unwrapped.meta) homepage platforms license;
     hydraPlatforms = [ ];
     maintainers = with maintainers; [ joachifm ];
+    knownVulnerabilities = [ "Support ended in August 2018." ];
   };
 }
