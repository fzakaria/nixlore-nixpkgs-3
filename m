From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] top-level: add appimage-packages.nix
Date: Mon, 09 Mar 2020 21:17:35 +0000
Message-ID: <82182.patch.e2fb3e104bd7@nixpkgs.nixlore.dev>
In-Reply-To: <82182@nixpkgs.nixlore.dev>
References: <82182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82182/commits/e2fb3e104bd714c7be990314d025fd6eba87322d
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix      |  4 +-
 pkgs/top-level/appimage-packages.nix | 64 ++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/top-level/appimage-packages.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 340408715117..09c396571a4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -115,6 +115,8 @@ in
 
   appimageTools = callPackage ../build-support/appimage { };
 
+  appimagePackages = recurseIntoAttrs (callPackage ./appimage-packages.nix { });
+
   ensureNewerSourcesHook = { year }: makeSetupHook {}
     (writeScript "ensure-newer-sources-hook.sh" ''
       postUnpackHooks+=(_ensureNewerSources)
@@ -3492,7 +3494,7 @@ in
   fuse-7z-ng = callPackage ../tools/filesystems/fuse-7z-ng { };
 
   fuse-overlayfs = callPackage ../tools/filesystems/fuse-overlayfs {};
-  
+
   fusee-interfacee-tk = callPackage ../applications/misc/fusee-interfacee-tk { };
 
   fusee-launcher = callPackage ../development/tools/fusee-launcher { };
diff --git a/pkgs/top-level/appimage-packages.nix b/pkgs/top-level/appimage-packages.nix
new file mode 100644
index 000000000000..e9a476042a1e
--- /dev/null
+++ b/pkgs/top-level/appimage-packages.nix
@@ -0,0 +1,64 @@
+{ appimageTools, stdenv, fetchurl, fetchzip, fetchFromGitHub }:
+
+# fetchzip is for compatibility, bother AppImage builder about that :
+# https://docs.appimage.org/packaging-guide/distribution.html#do-not-put-appimages-into-other-archives
+
+
+let
+  self = appimagePackages;
+  appimagePackages = with self; {
+
+  buildAppImage = {
+    name,
+    version,
+    src,
+    meta,
+    ...
+  } @ attrs:
+    let
+      name = "${attrs.name}-${attrs.version}";
+      attrs' = builtins.removeAttrs attrs ["version"];
+    in appimageTools.wrapType2 (attrs' //  {
+      inherit name src;
+      meta = {
+        license = stdenv.lib.licenses.unfree;
+        platforms = [ "x86_64-linux" ];
+        description = throw "please write meta.description";
+      } // attrs.meta;
+  });
+
+  beakerbrowser = buildAppImage rec {
+      name = "beakerbrowser";
+      version = "0.8.8";
+      src = fetchurl {
+        url = "https://github.com/beakerbrowser/beaker/releases/download/${version}/Beaker.Browser.${version}.AppImage";
+        sha256 = "a190f1ca3266b2cb62a76b5a957a3e42b14726ca2732a2797c6fce40aaead695";
+      };
+      meta.description = "Experimental peer-to-peer Web browser";
+  };
+
+  colobot = buildAppImage rec {
+      name = "colobot";
+      version = "0.1.12-alpha";
+      src = fetchurl {
+        url = "https://colobot.info/files/releases/0.1.12-alpha/Colobot-${version}-x86_64.AppImage";
+        sha256 = "da1b5b3ac8a072d1999c2ac8c65a6c1e0aad3c1a97e5dfd72c9a8c7f30c60fa5";
+      };
+      meta.description = "RTS game, where you can program your units (bots) in a language called CBOT";
+      meta.license = stdenv.lib.licenses.gpl3;
+  };
+
+  retroshare = buildAppImage rec {
+      name = "retroshare";
+      version = "0.6.4";
+      extraPkgs = pkgs: with pkgs; [ gmp ];
+      src = fetchurl {
+        url = "https://download.opensuse.org/repositories/network:/retroshare/AppImage/retroshare-gui-${version}-latest-x86_64.AppImage";
+        sha256 = "1brxvm39q5lnnn7ahlsivi9glngn0vsf8kjkgjck3nwrql7pm5x8";
+      };
+      meta.description = "Decentralized Social Sharing Network";
+  };
+
+};
+
+in self
