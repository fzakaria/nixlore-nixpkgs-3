From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpd: Build and install docs and split outputs
Date: Sat, 16 May 2020 14:10:33 +0000
Message-ID: <87949.patch.08bdd8bc434e@nixpkgs.nixlore.dev>
In-Reply-To: <87949@nixpkgs.nixlore.dev>
References: <87949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87949/commits/08bdd8bc434ea0bd2c6eb4fb1a3a74870d7307c5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index bd28a7db3835..44118277a28b 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -19,6 +19,9 @@
 # Tag support
 , libid3tag
 , nixosTests
+# For documentation
+, doxygen
+, python3Packages # for sphinx-build
 # For tests
 , gtest
 , fetchpatch # used to fetch an upstream patch fixing a failing test
@@ -146,6 +149,8 @@ let
         meson
         ninja
         pkg-config
+        python3Packages.sphinx
+        doxygen
       ];
 
       # Otherwise, the meson log says:
@@ -159,7 +164,12 @@ let
 
       mesonAutoFeatures = "disabled";
 
+      outputs = [ "out" "doc" "man" ];
+
       mesonFlags = [
+        # Documentation is enabled unconditionally but it's not installed
+        # unconditionally thanks to the outputs being split
+        "-Ddocumentation=true"
         "-Dtest=true"
       ]
         ++ map (x: "-D${x}=enabled") features_
