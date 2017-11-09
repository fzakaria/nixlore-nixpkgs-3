From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qdigidoc: enable parallel building
Date: Thu, 09 Nov 2017 09:43:12 +0000
Message-ID: <31429.patch.db919d1ac441@nixpkgs.nixlore.dev>
In-Reply-To: <31429@nixpkgs.nixlore.dev>
References: <31429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31429/commits/db919d1ac441d38b25d0df4bec0bed323adebda6
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/qdigidoc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
index 90f8bcaf746e..87c9fc59a5bd 100644
--- a/pkgs/tools/security/qdigidoc/default.nix
+++ b/pkgs/tools/security/qdigidoc/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
                   openldap gettext desktop_file_utils makeWrapper
                 ];
 
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     description = "Qt based UI application for verifying and signing digital signatures";
     homepage = http://www.id.ee/;
