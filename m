From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] monitoring-plugins: 2.2.0 -> 2.2
Date: Thu, 08 Mar 2018 05:47:39 +0000
Message-ID: <36490.patch.36a94b3d5ee9@nixpkgs.nixlore.dev>
In-Reply-To: <36490@nixpkgs.nixlore.dev>
References: <36490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36490/commits/36a94b3d5ee9deb65365c9e24c99ed9a1f60d855
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream calls this release v2.2, so it doesn't make sense to make up a
patch version. This is consistent with most other major package
repositories.
---
 pkgs/servers/monitoring/plugins/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
index 808257ca121f..1b839d7ba24a 100644
--- a/pkgs/servers/monitoring/plugins/default.nix
+++ b/pkgs/servers/monitoring/plugins/default.nix
@@ -4,18 +4,17 @@
 with stdenv.lib;
 
 let
-  majorVersion = "2.2";
-  minorVersion = ".0";
+  version = "2.2";
 
   binPath = makeBinPath [ coreutils gnugrep gnused lm_sensors net_snmp ];
 
 in stdenv.mkDerivation rec {
-  name = "monitoring-plugins-${majorVersion}${minorVersion}";
+  name = "monitoring-plugins-${version}";
 
   src = fetchFromGitHub {
     owner  = "monitoring-plugins";
     repo   = "monitoring-plugins";
-    rev    = "v${majorVersion}";
+    rev    = "v${version}";
     sha256 = "1pw7i6d2cnb5nxi2lbkwps2qzz04j9zd86fzpv9ka896b4aqrwv1";
   };
 
