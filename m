From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/81] Move params in to the store, was helpful for debugging, not needed anymore
Date: Tue, 03 Sep 2019 17:42:07 +0000
Message-ID: <68020.patch.31463d729f54@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/31463d729f5426766e246eaf00473751c93a7cbe
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index c70d224e290f..4f0525a0c171 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -19,8 +19,8 @@ let
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${builtins.toString ./../../docbook-xsl-1.79.2/xhtml/chunkfast.xsl}" />
-      <xsl:import href="${builtins.toString ./parameters.xsl}"/>
+      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
+      <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
 
@@ -30,7 +30,7 @@ let
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
       <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
-      <xsl:import href="${builtins.toString ./parameters.xsl}"/>
+      <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
 
