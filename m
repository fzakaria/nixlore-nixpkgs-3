From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freeswitch: remove helper script to reduce closure size
Date: Tue, 12 Feb 2019 20:49:38 +0000
Message-ID: <55665.patch.6bdbe0992575@nixpkgs.nixlore.dev>
In-Reply-To: <55665@nixpkgs.nixlore.dev>
References: <55665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55665/commits/6bdbe0992575409e39ea77a772a39d72901ecc8f
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helper script appears to compile freeswitch modules and requires
perl. Seems more useful at compile-time rather than the main output.
---
 pkgs/servers/sip/freeswitch/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
index a1ecbaf8b0d6..c37eaad2f7fb 100644
--- a/pkgs/servers/sip/freeswitch/default.nix
+++ b/pkgs/servers/sip/freeswitch/default.nix
@@ -118,6 +118,11 @@ stdenv.mkDerivation rec {
     cp "${modulesConf}" modules.conf
   '';
 
+  postInstall = ''
+    # helper for compiling modules... not generally useful; also pulls in perl dependency
+    rm "$out"/bin/fsxs
+  '';
+
   meta = {
     description = "Cross-Platform Scalable FREE Multi-Protocol Soft Switch";
     homepage = https://freeswitch.org/;
