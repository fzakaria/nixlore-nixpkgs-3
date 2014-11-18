From: "Attila Sztupak" <attila.sztupak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crashplan: 3.6.3 -> 3.6.4
Date: Tue, 18 Nov 2014 13:25:31 +0000
Message-ID: <5029.patch.76167c6d15c7@nixpkgs.nixlore.dev>
In-Reply-To: <5029@nixpkgs.nixlore.dev>
References: <5029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5029/commits/76167c6d15c741fea506f367e0b9021cce04783a
X-GitHub-Login: sztupi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/crashplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index 8359c0dbc392..1a78dea21578 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, makeWrapper, jre, cpio, gawk, gnugrep, gnused, procps, swt, gtk2, glib, libXtst }:
 
-let version = "3.6.3";
+let version = "3.6.4";
 
 in stdenv.mkDerivation rec {
   name = "crashplan-${version}";
 
   crashPlanArchive = fetchurl {
     url = "http://download.crashplan.com/installs/linux/install/CrashPlan/CrashPlan_${version}_Linux.tgz";
-    sha256 = "0v01fzc62bxr6lpamnxg1nb7vh4a8ky6mahbq76kmjxfqv7q0mb0";
+    sha256 = "0xmzpxfm8vghk552jy167wg1nky1pp93dqds1p922hn73g0x5cv3";
   };
 
   srcs = [ crashPlanArchive ];
