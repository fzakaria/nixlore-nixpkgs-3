From: "Gabriel Gonzalez" <gabriel@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Improve documentation
Date: Sat, 14 Oct 2017 03:23:46 +0000
Message-ID: <30399.patch.3a53c2fd1e5a@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399/commits/3a53c2fd1e5ad13845a5220b6a04b344e6a53b23
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/bootstrap.xml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/doc/bootstrap.xml b/doc/bootstrap.xml
index 5d28a0ea03ae..888a53425256 100644
--- a/doc/bootstrap.xml
+++ b/doc/bootstrap.xml
@@ -109,15 +109,22 @@ with rec {
 #
 # e.g: If this directory were to contain these `.json` files:
 #
+# ```
 # .
 # ├── 16_09.json
 # ├── 17_03.json
 # └── 17_09.json
+# ```
 #
 # ... then this file would produce this attribute set:
 #
-# $ nix-instantiate --eval --expr 'import ./default.nix'
+# ```
+# $ nix-instantiate --eval ./default.nix
 # { 16_09 = <CODE>; 17_03 = <CODE>; 17_09 = <CODE>; }
+# ```
+#
+# ... where each field is a derivation that fetches the corresponding `nixpkgs`
+# source tree
 pinnedNixpkgs
 ]]></programlisting>
 </chapter>
