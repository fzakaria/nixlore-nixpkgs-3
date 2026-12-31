From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefisettings: 0.1.6-unstable-2026-11-05 -> 0.1.6-unstable-2026-11-11
Date: Thu, 31 Dec 2026 15:42:02 +0000
Message-ID: <609871.patch.c4bc273b97d4@nixpkgs.nixlore.dev>
In-Reply-To: <609871@nixpkgs.nixlore.dev>
References: <609871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609871/commits/c4bc273b97d4b21cc582d955bea791c217c8ca48
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip two unit tests that fail in the nixpkgs build environment:

- hii::firmware_memory::tests::read_runtime_map_fails_on_a_bad_map:
  asserts an older Rust stdlib error string for integer overflow.
- hii::efivarfs::tests::efivar_names_list_a_name_with_a_surrogate:
  creates a non-UTF-8 filename, failing with EILSEQ on utf8only
  filesystems such as ZFS.

Assisted-by: agy:gemini-neon
---
 pkgs/by-name/ue/uefisettings/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
index f1f933fd49b3..831dc4bc9c56 100644
--- a/pkgs/by-name/ue/uefisettings/package.nix
+++ b/pkgs/by-name/ue/uefisettings/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "uefisettings";
-  version = "0.1.6-unstable-2026-11-05";
+  version = "0.1.6-unstable-2026-11-11";
 
   src = fetchFromGitHub {
     owner = "linuxboot";
     repo = "uefisettings";
-    rev = "51b4472c8b6d0bcbaafe248a6fb267bd4d01ff07";
-    hash = "sha256-LOx5KJIoP8NHVPq5B9QgiaiJUXjpcCkoSgcmBbgWvRE=";
+    rev = "2c8449282bc07207b507a07b946e9746243fa103";
+    hash = "sha256-NPcA6xWUuPocr8JHoCsOgUKmBzA04uBCDSYtgFATQEw=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
 
-  cargoHash = "sha256-BBZWF069TH06J9c6imYlNEeef2hGlv0qAdIKojAdYCs=";
+  cargoHash = "sha256-K9jaUZTbnj3PAqI77Xkk1mmodTFWCw4eZ/MoDAFPlF0=";
 
   checkFlags = [
     # Expects filesystem access to /proc and rootfs
@@ -27,6 +27,10 @@ rustPlatform.buildRustPackage {
     # Expects FHS
     "--skip=ilorest::blobstore::Transport"
     "--skip=ilorest::chif::IloRestChif"
+    # Asserts an older Rust stdlib error string for integer overflow
+    "--skip=hii::firmware_memory::tests::read_runtime_map_fails_on_a_bad_map"
+    # Creates a non-UTF-8 filename, failing with EILSEQ on utf8only filesystems (e.g. ZFS)
+    "--skip=hii::efivarfs::tests::efivar_names_list_a_name_with_a_surrogate"
   ];
 
   meta = {
