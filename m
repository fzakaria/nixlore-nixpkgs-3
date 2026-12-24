From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] bcachefs-tools: substitute absolute path to libsystemd.so.0 in dlopen
Date: Thu, 24 Dec 2026 09:40:58 +0000
Message-ID: <606832.patch.eee31f995366@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/eee31f9953663e5ac891316fea2705435fa12082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd is used here instead of systemdLibs because a later commit will
also need to reference its systemd-ask-password executable.

(cherry picked from commit 633fa888c48457ea6f6299d73f79a83440b116f0)
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 58debff2a0e1..2a6dbd64d46e 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -21,6 +21,8 @@
   rustc,
   rustPlatform,
   rust-bindgen,
+  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   jq,
   makeWrapper,
   nix-update-script,
@@ -61,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace src/commands/mount.rs \
       --replace-fail 'std::process::Command::new("modprobe")' 'std::process::Command::new("${lib.getExe' kmod "modprobe"}")'
+  ''
+  + lib.optionalString systemdSupport ''
+    substituteInPlace src/commands/fusemount.rs \
+      --replace-fail 'c"libsystemd.so.0"' 'c"${lib.getLib systemd}/lib/libsystemd.so.0"'
   '';
 
   nativeBuildInputs = [
