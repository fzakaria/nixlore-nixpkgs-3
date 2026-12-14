From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsigrok-sipeed: add update script
Date: Mon, 14 Dec 2026 22:41:33 +0000
Message-ID: <602529.patch.5e0c3bf236b0@nixpkgs.nixlore.dev>
In-Reply-To: <602529@nixpkgs.nixlore.dev>
References: <602529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602529/commits/5e0c3bf236b00ae3a92e34a30140d111688ca2cc
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigrok-sipeed/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libsigrok-sipeed/package.nix b/pkgs/by-name/li/libsigrok-sipeed/package.nix
index 12eddd96e509..64b58fe6f565 100644
--- a/pkgs/by-name/li/libsigrok-sipeed/package.nix
+++ b/pkgs/by-name/li/libsigrok-sipeed/package.nix
@@ -17,6 +17,8 @@
   libieee1284,
   bluez,
   sigrok-firmware-fx2lafw,
+  unstableGitUpdater,
+  writeShellScript,
 }:
 #To future maintainers this package should be deprecated and or removed when https://github.com/sigrokproject/libsigrok/pull/275 gets merged
 stdenv.mkDerivation {
@@ -76,6 +78,11 @@ stdenv.mkDerivation {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    branch = "slogic-dev";
+    tagConverter = writeShellScript "libsigrok-version" ''grep -Po '(?<=AC_INIT\(\[libsigrok\], \[).+(?=\])' configure.ac'';
+  };
+
   meta = {
     description = "A fork of libsigrok with slogic devices support ";
     homepage = "https://github.com/sipeed/libsigrok/";
