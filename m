From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exfat-nofuse: build only for kernels < 4.10
Date: Tue, 28 Feb 2017 14:52:06 +0000
Message-ID: <23278.patch.af7ccaf8c872@nixpkgs.nixlore.dev>
In-Reply-To: <23278@nixpkgs.nixlore.dev>
References: <23278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23278/commits/af7ccaf8c872fa1325a9aad537fcdafa638ec897
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/exfat/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/exfat/default.nix b/pkgs/os-specific/linux/exfat/default.nix
index dcdafbcc8f94..394092b8da93 100644
--- a/pkgs/os-specific/linux/exfat/default.nix
+++ b/pkgs/os-specific/linux/exfat/default.nix
@@ -1,5 +1,9 @@
 { stdenv, fetchFromGitHub, kernel }:
 
+# Upstream build for kernel > 4.10 is currently broken
+# Reference: https://github.com/dorimanx/exfat-nofuse/issues/103
+assert stdenv.lib.versionOlder kernel.version "4.10";
+
 stdenv.mkDerivation rec {
   name = "exfat-nofuse-${version}-${kernel.version}";
   version = "2017-01-03";
