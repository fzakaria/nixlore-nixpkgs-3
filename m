From: "Gregor Pogacnik" <1640719+fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] SleepyHead: use libsForQt5.callPackage
Date: Sun, 24 May 2020 19:09:00 +0000
Message-ID: <88806.patch.d8fdf0e29ad5@nixpkgs.nixlore.dev>
In-Reply-To: <88806@nixpkgs.nixlore.dev>
References: <88806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88806/commits/d8fdf0e29ad577105cdf2fd342479ad8f47da3dc
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sleepyhead/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sleepyhead/default.nix b/pkgs/applications/misc/sleepyhead/default.nix
index 0dae5e38b2f2..a1c0e35040d4 100644
--- a/pkgs/applications/misc/sleepyhead/default.nix
+++ b/pkgs/applications/misc/sleepyhead/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, qt5, zlib, libGLU, libX11 }:
+{ stdenv, fetchgit, qt5, zlib, libGLU, libX11, wrapQtAppsHook }:
 
 let
   name = "sleepyhead-${version}";
@@ -19,6 +19,8 @@ in qt5.mkDerivation {
     libX11
   ];
 
+  nativeBuildInputs = [ wrapQtAppsHook ];
+
   patchPhase = ''
     patchShebangs configure
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4dfc9b3e340e..89fbcdba315f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6658,7 +6658,7 @@ in
 
   sleuthkit = callPackage ../tools/system/sleuthkit {};
 
-  sleepyhead = callPackage ../applications/misc/sleepyhead {};
+  sleepyhead = libsForQt5.callPackage ../applications/misc/sleepyhead {};
 
   slirp4netns = callPackage ../tools/networking/slirp4netns/default.nix { };
 
