From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docbook-xsl-*: add missing install hooks
Date: Fri, 18 Sep 2026 22:44:10 +0000
Message-ID: <564739.patch.3f27df0c2dbc@nixpkgs.nixlore.dev>
In-Reply-To: <564739@nixpkgs.nixlore.dev>
References: <564739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564739/commits/3f27df0c2dbc1e564a1bed0a06bd5aacc19c326d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index 3f00f85c4f0d..bb6f957c8b3b 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
@@ -67,6 +67,8 @@ let
         dontBuild = true;
 
         installPhase = ''
+          runHook preInstall
+
           dst=$out/share/xml/${finalAttrs.pname}
           mkdir -p $dst
           rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
@@ -78,6 +80,8 @@ let
 
           # More backwards compatibility
           ln -s $dst $out/share/xml/docbook-xsl${legacySuffix}
+
+          runHook postInstall
         '';
 
         passthru.dbtoepub = writeScriptBin "dbtoepub" ''
