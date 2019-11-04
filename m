From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] systemd: Do optimised build
Date: Mon, 04 Nov 2019 22:31:02 +0000
Message-ID: <72802.patch.62593e70c3f1@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/62593e70c3f1e01d368f0cd110551ccc6571af26
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 621f0daf5078..ea249052f497 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -113,6 +113,8 @@ stdenv.mkDerivation {
   #dontAddPrefix = true;
 
   mesonFlags = [
+    "-Db_ndebug=true"
+    "-Db_lto=true"
     "-Db_pie=true"
 
     "-Drootprefix=${placeholder "out"}"
@@ -195,6 +197,7 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     mesonFlagsArray+=(-Dntp-servers="0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
+    export AR="gcc-ar"  # For LTO
     export LC_ALL="en_US.UTF-8";
     # FIXME: patch this in systemd properly (and send upstream).
     # already fixed in f00929ad622c978f8ad83590a15a765b4beecac9: (u)mount
