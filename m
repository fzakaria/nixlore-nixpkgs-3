From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] systemd: Optionally remove systemd-analyze
Date: Mon, 04 Nov 2019 22:31:01 +0000
Message-ID: <72802.patch.094a66a174cd@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/094a66a174cdb594c21a786abe0b52dc2856d282
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* It is very fat and not needed for a minimalistic build.
---
 pkgs/os-specific/linux/systemd/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 38f2517fccc4..621f0daf5078 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -36,6 +36,9 @@
 , withEfi ? stdenv.hostPlatform.isEfi
 , withImportd ? true
 
+# systemd-analyze is quite fat, so it is useful to drop it for minimal build
+, withAnalyze ? true
+
 , bashInteractive
 , debugShell ? "${bashInteractive}/bin/bash"
 
@@ -275,6 +278,10 @@ stdenv.mkDerivation {
     # "kernel-install" shouldn't be used on NixOS.
     find $out -name "*kernel-install*" -exec rm {} \;
 
+  '' + lib.optionalString (!withAnalyze) ''
+    rm "$out"/bin/systemd-analyze
+  '' + ''
+
     # Keep only libudev and libsystemd in the lib output.
     mkdir -p $out/lib
     mv $lib/lib/libnss* $out/lib/
