From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] firefox-mobile: 5.5.1 -> 5.5.2
Date: Mon, 14 Dec 2026 21:29:11 +0000
Message-ID: <602501.patch.162d1bb3b0a6@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/162d1bb3b0a65baa28130663b7009302be0dd68a
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Mark app as mobile-friendly by setting X-Purism-FormFactor
* Update to 5.5.2
* Make package overridable by `config.programs.firefox`
* Update description & homepage
* Add updateScript
* Add myself as maintainer

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/fi/firefox-mobile/package.nix | 84 ++++++++++++++++------
 1 file changed, 64 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fi/firefox-mobile/package.nix b/pkgs/by-name/fi/firefox-mobile/package.nix
index e191c6277a87..adf7324bb310 100644
--- a/pkgs/by-name/fi/firefox-mobile/package.nix
+++ b/pkgs/by-name/fi/firefox-mobile/package.nix
@@ -1,43 +1,87 @@
 {
+  lib,
   runCommand,
   fetchFromGitLab,
-  wrapFirefox,
-  firefox-unwrapped,
-}:
-
+  firefox,
+  gitUpdater,
+  ...
+}@args:
 let
-  pkg = fetchFromGitLab {
+  cleanArgs = removeAttrs args [
+    "lib"
+    "runCommand"
+    "fetchFromGitLab"
+    "firefox"
+    "gitUpdater"
+  ];
+  version = "5.5.2";
+  src = fetchFromGitLab {
     domain = "gitlab.nura.eco";
     owner = "nura";
     repo = "mobile-config-firefox";
-    rev = "5.5.1";
-    hash = "sha256-kIMeVKUI8/MdCJIkBlcYYEUnN7+ciDpKuReAeKkn8VY=";
+    tag = version;
+    hash = "sha256-XxOLkTyEYTfdK55dsfZOL8GguHv/6JdmAv2xwcoaxDY=";
   };
   mobileConfigDir = runCommand "mobile-config-firefox" { } ''
     mkdir -p $out
-    cp -r ${pkg}/src/modules/. $out/
-    cp -r ${pkg}/src/themes $out/
+    cp -r ${src}/src/modules/. $out/
+    cp -r ${src}/src/themes $out/
   '';
 
   mobileConfigAutoconfig = runCommand "mobile-config-autoconfig.js" { } ''
-    substitute ${pkg}/src/mobile-config-autoconfig.js $out \
+    substitute ${src}/src/mobile-config-autoconfig.js $out \
       --replace-fail "/usr/lib/mobile-config-firefox" "${mobileConfigDir}"
   '';
 
   mobileConfigPrefs = runCommand "mobile-config-prefs.js" { } ''
     # Remove the autoconfig setup lines since we handle that through extraPrefsFiles
-    grep -v "general.config.filename" ${pkg}/src/mobile-config-prefs.js | \
+    grep -v "general.config.filename" ${src}/src/mobile-config-prefs.js | \
     grep -v "general.config.obscure_value" | \
     grep -v "general.config.sandbox_enabled" > $out
   '';
 in
-wrapFirefox firefox-unwrapped {
-  extraPrefsFiles = [
-    mobileConfigAutoconfig
-    mobileConfigPrefs
-  ];
+(firefox.override (
+  prev:
+  (
+    cleanArgs
+    // {
+      pname = "firefox-mobile";
 
-  extraPoliciesFiles = [
-    "${pkg}/src/policies.json"
-  ];
-}
+      extraPrefsFiles =
+        (prev.extraPrefsFiles or [ ])
+        ++ (cleanArgs.extraPrefsFiles or [ ])
+        ++ [
+          mobileConfigAutoconfig
+          mobileConfigPrefs
+        ];
+
+      extraPoliciesFiles =
+        (prev.extraPoliciesFiles or [ ])
+        ++ (cleanArgs.extraPoliciesFiles or [ ])
+        ++ [
+          "${src}/src/policies.json"
+        ];
+    }
+  )
+)).overrideAttrs
+  (prev: {
+    desktopItem = prev.desktopItem.override (prevDesktop: {
+      extraConfig = (prevDesktop.extraConfig or { }) // {
+        X-Purism-FormFactor = "Workstation;Mobile;";
+      };
+    });
+
+    # Override position for updateScript
+    pos = __curPos;
+
+    passthru = (prev.passthru or { }) // {
+      inherit src version;
+      updateScript = gitUpdater { };
+    };
+
+    meta = (prev.meta or { }) // {
+      description = "Mobile and privacy friendly configuration for Firefox";
+      maintainers = (prev.meta.maintainers or [ ]) ++ (with lib.maintainers; [ ungeskriptet ]);
+      homepage = "https://gitlab.nura.eco/nura/mobile-config-firefox";
+    };
+  })
