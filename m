From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] knot-resolver: disable part of tests on darwin, for now
Date: Sat, 20 Apr 2019 11:18:11 +0000
Message-ID: <59924.patch.75369ad99109@nixpkgs.nixlore.dev>
In-Reply-To: <59924@nixpkgs.nixlore.dev>
References: <59924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59924/commits/75369ad991095cb63f915d62203384da1f061b24
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/knot-resolver/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index deb2c21aebaf..34791cfdd71d 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -51,11 +51,10 @@ unwrapped = stdenv.mkDerivation rec {
     "-Dinstall_kresd_conf=disabled" # not really useful; examples are inside share/doc/
     "--default-library=static" # not used by anyone
   ]
-  ++ optionals doInstallCheck [
-    "-Dunit_tests=enabled"
-    "-Dconfig_tests=enabled"
+  ++ optional doInstallCheck "-Dunit_tests=enabled"
+  ++ optional (doInstallCheck && !stdenv.isDarwin) "-Dconfig_tests=enabled"
     #"-Dextra_tests=enabled" # not suitable as in-distro tests; many deps, too.
-  ];
+  ;
 
   postInstall = ''
     rm "$out"/lib/libkres.a
