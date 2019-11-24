From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc: Fix and clarify `allowInsecurePredicate` example
Date: Sun, 24 Nov 2019 17:34:49 +0000
Message-ID: <74058.patch.97baa2e21bcf@nixpkgs.nixlore.dev>
In-Reply-To: <74058@nixpkgs.nixlore.dev>
References: <74058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74058/commits/97baa2e21bcfad1c4e21333c31b6d12385b2e18e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had made inbalanced parens. Remove unneeded parens for legibility too.
---
 doc/configuration.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index 0d9786c2d6a2..6720f54374a1 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -272,7 +272,7 @@
      very short names:
 <programlisting>
 {
-  allowInsecurePredicate = (pkg: (builtins.stringLength (lib.getName pkg) &lt;= 5);
+  allowInsecurePredicate = pkg: builtins.stringLength (lib.getName pkg) &lt;= 5;
 }
 </programlisting>
     </para>
