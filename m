From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] cups-filters: Fix finding GS in several filters
Date: Sat, 17 Jan 2015 10:39:13 +0000
Message-ID: <5811.patch.2928e8d8f24f@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/2928e8d8f24f74ee31b90e3fb7a8bb5c929b01ea
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c00d9f7e47980ae78c113ddabe10bce040dd87e)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/misc/cups/filters.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
index 6ec1840fb6c6..a6638a780e72 100644
--- a/pkgs/misc/cups/filters.nix
+++ b/pkgs/misc/cups/filters.nix
@@ -31,6 +31,13 @@ stdenv.mkDerivation rec {
       substituteInPlace config.h --replace ${cups}/share/cups/data $out/share/cups/data
     '';
 
+  postInstall =
+    ''
+      for i in $out/lib/cups/filter/{pstopdf,texttops,imagetops}; do
+        substituteInPlace $i --replace 'which ' 'type -p '
+      done
+    '';
+
   meta = {
     homepage = http://www.linuxfoundation.org/collaborate/workgroups/openprinting/cups-filters;
     description = "Backends, filters, and other software that was once part of the core CUPS distribution but is no longer maintained by Apple Inc";
