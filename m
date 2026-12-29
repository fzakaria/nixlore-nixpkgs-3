From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefoxpwa: avoid copying .desktop file
Date: Tue, 29 Dec 2026 22:43:10 +0000
Message-ID: <609181.patch.90fba56e2f47@nixpkgs.nixlore.dev>
In-Reply-To: <609181@nixpkgs.nixlore.dev>
References: <609181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609181/commits/90fba56e2f473f06e47adf1e91337e381a049c36
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firefoxpwa package is not a regular Firefox browser and does not
need the .desktop file.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 3 +++
 pkgs/top-level/all-packages.nix                           | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a8c04f9f89e1..b4c391293e51 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -62,6 +62,7 @@ let
       withGlvnd ? (!isDarwin),
       cfg ? config.${applicationName} or { },
       appDataDir ? null,
+      dontCopyDesktopItems ? false,
 
       ## Following options are needed for extra prefs & policies
       # For more information about anti tracking (german website)
@@ -538,6 +539,8 @@ let
               done
           fi
 
+        ''
+        + lib.optionalString (!dontCopyDesktopItems) ''
           install -m 644 -D -t $out/share/applications $desktopItem/share/applications/*
 
         ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81d525f61952..4b3af8572d6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7762,7 +7762,7 @@ with pkgs;
     pname = "firefox-bin";
   };
 
-  firefoxpwa = wrapFirefox firefoxpwa-unwrapped { };
+  firefoxpwa = wrapFirefox firefoxpwa-unwrapped { dontCopyDesktopItems = true; };
 
   librewolf = wrapFirefox librewolf-unwrapped {
     inherit (librewolf-unwrapped) extraPrefsFiles extraPoliciesFiles;
