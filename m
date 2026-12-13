From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] bcachefs-tools: substitute absolute path to libsystemd.so.0 in dlopen
Date: Sun, 13 Dec 2026 15:54:49 +0000
Message-ID: <601905.patch.be61777bae75@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/be61777bae75b9ecac3b01786c83998019ff1b13
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd is used here instead of systemdLibs because a later commit will
also need to reference its systemd-ask-password executable.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 81dfb227985b..3b20aae6d86f 100644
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
@@ -71,6 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace src/commands/mount.rs \
       --replace-fail 'std::process::Command::new("modprobe")' 'std::process::Command::new("${lib.getExe' kmod "modprobe"}")'
+  ''
+  + lib.optionalString systemdSupport ''
+    substituteInPlace src/commands/mount.rs src/commands/format_util.rs \
+      --replace-fail 'c"libsystemd.so.0"' 'c"${lib.getLib systemd}/lib/libsystemd.so.0"'
   '';
 
   nativeBuildInputs = [
