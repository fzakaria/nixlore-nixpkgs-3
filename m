From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: search Nix profiles for VST plugins
Date: Fri, 25 Dec 2026 11:31:52 +0000
Message-ID: <607193.patch.6fd8725c8b4f@nixpkgs.nixlore.dev>
In-Reply-To: <607193@nixpkgs.nixlore.dev>
References: <607193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607193/commits/6fd8725c8b4f1bf15d9ae8488a3fd2e82506f232
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ob/obs-studio/package.nix          |  6 +++++-
 .../ob/obs-studio/vst-nix-profiles.patch        | 17 +++++++++++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ob/obs-studio/vst-nix-profiles.patch

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 2731e7b00af9..2c37d5861341 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -132,11 +132,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = isLinux;
 
+  patches = [
+    # OBS's default VST paths miss Nix profiles
+    ./vst-nix-profiles.patch
+  ]
   # Build with Ninja instead of Xcode: without its Xcode, SDK and buildspec
   # checks, and with what Xcode would set up (ARC, modules, Swift's bridging
   # header, the bundle's rpaths and install names, GNU extensions for the SDK's
   # modules).
-  patches = optional isDarwin ./darwin-ninja.patch;
+  ++ optional isDarwin ./darwin-ninja.patch;
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/ob/obs-studio/vst-nix-profiles.patch b/pkgs/by-name/ob/obs-studio/vst-nix-profiles.patch
new file mode 100644
index 000000000000..17ab74cd9f0d
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio/vst-nix-profiles.patch
@@ -0,0 +1,17 @@
+--- a/plugins/obs-vst/obs-vst.cpp
++++ b/plugins/obs-vst/obs-vst.cpp
+@@ -214,7 +214,13 @@
+ 		         << "/usr/local/lib64/lxvst/"
+ 		         << "/usr/local/lib64/linux_vst/"
+ 		         << home + "/.vst/"
+-		         << home + "/.lxvst/";
++		         << home + "/.lxvst/"
++		         << home + "/.nix-profile/lib/vst/"
++		         << home + "/.nix-profile/lib/lxvst/"
++		         << "/etc/profiles/per-user/" + qEnvironmentVariable("USER") + "/lib/vst/"
++		         << "/etc/profiles/per-user/" + qEnvironmentVariable("USER") + "/lib/lxvst/"
++		         << "/run/current-system/sw/lib/vst/"
++		         << "/run/current-system/sw/lib/lxvst/";
+ 		// clang-format on
+ 	}
+ #endif
