From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/81] switch to chunkfast since we use xsltproc
Date: Tue, 03 Sep 2019 17:42:03 +0000
Message-ID: <68020.patch.154e92348a63@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/154e92348a63c7d90d60c3fd4780fa5fec25483f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index f4271cec9625..c70d224e290f 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -19,7 +19,7 @@ let
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${builtins.toString ./../../docbook-xsl-1.79.2/xhtml/chunk.xsl}" />
+      <xsl:import href="${builtins.toString ./../../docbook-xsl-1.79.2/xhtml/chunkfast.xsl}" />
       <xsl:import href="${builtins.toString ./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
