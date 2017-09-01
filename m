From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build chromium with clang
Date: Fri, 01 Sep 2017 12:26:54 +0000
Message-ID: <28822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28822
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2015 the upstream default is to use clang, even on linux.

I made a small diff, next step should be to tell chromium not to use third-party clang++

```
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 7802e1bf1b..b48f0f819e 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -187,7 +187,7 @@ let
       use_cups = cupsSupport;

       treat_warnings_as_errors = false;
-      is_clang = false;
+      is_clang = true;
       clang_use_chrome_plugins = false;
       remove_webcore_debug_symbols = true;
       use_gtk3 = true;
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 7aa02e2c57..456fc198d4 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -19,6 +19,7 @@ let
   callPackage = newScope chromium;

   chromium = {
+    inherit stdenv;
     upstream-info = (callPackage ./update.nix {}).getChannel channel;

     mkChromiumDerivation = callPackage ./common.nix {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 210d2bce43..547e82f20a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13660,6 +13660,7 @@ with pkgs;
   };

   chromium = callPackage ../applications/networking/browsers/chromium {
+    stdenv = libcxxStdenv;
     channel = "stable";
     pulseSupport = config.pulseaudio or true;
     enablePepperFlash = config.chromium.enablePepperFlash or false;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28822
