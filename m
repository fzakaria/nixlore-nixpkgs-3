From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin: fix build
Date: Thu, 01 Mar 2018 14:21:17 +0000
Message-ID: <36166.patch.e5bb092a5a51@nixpkgs.nixlore.dev>
In-Reply-To: <36166@nixpkgs.nixlore.dev>
References: <36166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36166/commits/e5bb092a5a5143f1a14f4d7f4089bd4a80b26dbe
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pgadmin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/pgadmin/default.nix b/pkgs/applications/misc/pgadmin/default.nix
index 889f516f00b7..f8f9c9a6d816 100644
--- a/pkgs/applications/misc/pgadmin/default.nix
+++ b/pkgs/applications/misc/pgadmin/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  patchPhase = ''
+    patchShebangs pgadmin/ui/embed-xrc
+  '';
+
   preConfigure = ''
     substituteInPlace pgadmin/ver_svn.sh --replace "bin/bash" "$shell"
   '';
