From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint: don't install tests
Date: Mon, 21 Dec 2026 17:48:34 +0000
Message-ID: <605629.patch.9fbeecfd8678@nixpkgs.nixlore.dev>
In-Reply-To: <605629@nixpkgs.nixlore.dev>
References: <605629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605629/commits/9fbeecfd8678940ae350d0d32560c2e2c32102a6
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfprint/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfprint/package.nix b/pkgs/by-name/li/libfprint/package.nix
index 04f2c31fb938..070abd65f080 100644
--- a/pkgs/by-name/li/libfprint/package.nix
+++ b/pkgs/by-name/li/libfprint/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   pkg-config,
   meson,
   python3,
@@ -70,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Include virtual drivers for fprintd tests
     "-Ddrivers=all"
     "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
+    # Installing tests pulls python3 into the runtime closure
+    "-Dinstalled-tests=false"
   ];
 
   nativeInstallCheckInputs = [
