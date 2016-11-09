From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Fixing issue with yellow icons.
Date: Wed, 09 Nov 2016 22:07:54 +0000
Message-ID: <20293.patch.27599d7d68fe@nixpkgs.nixlore.dev>
In-Reply-To: <20293@nixpkgs.nixlore.dev>
References: <20293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20293/commits/27599d7d68fea50356f1faaaae19ab5a2a09a979
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause of the issue is that the build system does not copy chrome_200_percent.pak into the output.
---
 .../networking/browsers/chromium/common.nix   |  1 +
 .../patches/ui_resources_200_percent.patch    | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/chromium/patches/ui_resources_200_percent.patch

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index a31a5a953e91..02390bb094a1 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -106,6 +106,7 @@ let
     patches = [
       ./patches/glibc-2.24.patch
       ./patches/nix_plugin_paths_52.patch
+      ./patches/ui_resources_200_percent.patch
     ] ++ optional enableWideVine ./patches/widevine.patch;
 
     postPatch = ''
diff --git a/pkgs/applications/networking/browsers/chromium/patches/ui_resources_200_percent.patch b/pkgs/applications/networking/browsers/chromium/patches/ui_resources_200_percent.patch
new file mode 100644
index 000000000000..9fbe8fd9c96c
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/ui_resources_200_percent.patch
@@ -0,0 +1,29 @@
+--- a/ui/resources/BUILD.gn	2016-11-09 22:48:28.509443093 +0100
++++ b/ui/resources/BUILD.gn	2016-11-09 22:52:26.110380470 +0100
+@@ -62,6 +62,17 @@
+       "//ui/resources",
+     ]
+   }
++  copy("copy_ui_resources_200_percent") {
++    sources = [
++      "$root_gen_dir/ui/resources/ui_resources_200_percent.pak",
++    ]
++    outputs = [
++      "$root_out_dir/ui_resources_200_percent.pak",
++    ]
++    deps = [
++      "//ui/resources",
++    ]
++  }
+ }
+ 
+ # On iOS and Mac the string resources need to go into a locale subfolder, which
+@@ -186,7 +197,7 @@
+   }
+ 
+   if (!is_mac) {
+-    deps += [ ":copy_ui_resources_100_percent" ]
++    deps += [ ":copy_ui_resources_100_percent", ":copy_ui_resources_200_percent" ]
+   }
+ 
+   if (is_chromeos) {
