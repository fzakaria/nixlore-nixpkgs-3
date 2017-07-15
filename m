From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] Restore the source link
Date: Sat, 15 Jul 2017 03:18:33 +0000
Message-ID: <27394.patch.6ee96aa070df@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/6ee96aa070dff1fad8a05ee1b6b08028ee013437
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/doc/default.nix b/doc/default.nix
index 6a1a42382c2d..6a816503d464 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -100,16 +100,23 @@ let
           <refpurpose>${typeDocbook}</refpurpose>
         </refnamediv>
 
+        <refsect1>
+          <title></title>
+          <para>${mkGithubLink pos.file pos.line}</para>
+        </refsect1>
+
         <refsect1 role="description">
           <title>Description</title>
           <para>${description}</para>
         </refsect1>
 
         ${paramsDocbook}
-        <!--<para>${mkGithubLink pos.file pos.line}</para>-->
+
         ${returnDocbook}
 
         ${exampleDocbook}
+
+
       </refentry>
 
     '';
