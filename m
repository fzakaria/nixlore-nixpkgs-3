From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:41 +0000
Message-ID: <72244.patch.0ba2c6b1edcd@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/0ba2c6b1edcd5abce4ebfc172bce27a7c1380bee
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/unfree.org | 18 ++++++++++++++++++
 doc/builders/packages/unfree.xml | 13 -------------
 2 files changed, 18 insertions(+), 13 deletions(-)
 create mode 100644 doc/builders/packages/unfree.org
 delete mode 100644 doc/builders/packages/unfree.xml

diff --git a/doc/builders/packages/unfree.org b/doc/builders/packages/unfree.org
new file mode 100644
index 000000000000..9c302f353ec7
--- /dev/null
+++ b/doc/builders/packages/unfree.org
@@ -0,0 +1,18 @@
+* Unfree software
+  :PROPERTIES:
+  :CUSTOM_ID: unfree-software
+  :END:
+
+All users of Nixpkgs are free software users, and many users (and
+developers) of Nixpkgs want to limit and tightly control their exposure
+to unfree software. At the same time, many users need (or want) to run
+some specific pieces of proprietary software. Nixpkgs includes some
+expressions for unfree software packages. By default unfree software
+cannot be installed and doesn't show up in searches. To allow installing
+unfree software in a single Nix invocation one can export
+=NIXPKGS_ALLOW_UNFREE=1=. For a persistent solution, users can set
+=allowUnfree= in the Nixpkgs configuration.
+
+Fine-grained control is possible by defining =allowUnfreePredicate=
+function in config; it takes the =mkDerivation= parameter attrset and
+returns =true= for unfree packages that should be allowed.
diff --git a/doc/builders/packages/unfree.xml b/doc/builders/packages/unfree.xml
deleted file mode 100644
index 3d4f199f8fb0..000000000000
--- a/doc/builders/packages/unfree.xml
+++ /dev/null
@@ -1,13 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="unfree-software">
- <title>Unfree software</title>
-
- <para>
-  All users of Nixpkgs are free software users, and many users (and developers) of Nixpkgs want to limit and tightly control their exposure to unfree software. At the same time, many users need (or want) to run some specific pieces of proprietary software. Nixpkgs includes some expressions for unfree software packages. By default unfree software cannot be installed and doesn’t show up in searches. To allow installing unfree software in a single Nix invocation one can export <literal>NIXPKGS_ALLOW_UNFREE=1</literal>. For a persistent solution, users can set <literal>allowUnfree</literal> in the Nixpkgs configuration.
- </para>
-
- <para>
-  Fine-grained control is possible by defining <literal>allowUnfreePredicate</literal> function in config; it takes the <literal>mkDerivation</literal> parameter attrset and returns <literal>true</literal> for unfree packages that should be allowed.
- </para>
-</section>
