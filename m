From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] Relocate the Source link
Date: Sat, 15 Jul 2017 03:18:37 +0000
Message-ID: <27394.patch.f61e7bcf162a@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/f61e7bcf162a65e677dbc2adb324e4e38a4b64c6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/lib.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/doc/lib.nix b/doc/lib.nix
index 80ec4b43dbfa..3e31fbdd6e16 100644
--- a/doc/lib.nix
+++ b/doc/lib.nix
@@ -103,14 +103,10 @@ let
           <refpurpose>${typeDocbook}</refpurpose>
         </refnamediv>
 
-        <refsect1>
-          <title></title>
-          <para>${mkGithubLink pos.file pos.line}</para>
-        </refsect1>
-
         <refsect1 role="description">
           <title>Description</title>
           <para>${description}</para>
+          <para>Source: ${mkGithubLink pos.file pos.line}</para>
         </refsect1>
 
         ${paramsDocbook}
