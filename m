From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:30 +0000
Message-ID: <72244.patch.c71847a21c47@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/c71847a21c475f803ac6e7465112b1e06096b047
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/elm.org | 13 +++++++++++++
 doc/builders/packages/elm.xml | 17 -----------------
 2 files changed, 13 insertions(+), 17 deletions(-)
 create mode 100644 doc/builders/packages/elm.org
 delete mode 100644 doc/builders/packages/elm.xml

diff --git a/doc/builders/packages/elm.org b/doc/builders/packages/elm.org
new file mode 100644
index 000000000000..e73ed6239086
--- /dev/null
+++ b/doc/builders/packages/elm.org
@@ -0,0 +1,13 @@
+* Elm
+  :PROPERTIES:
+  :CUSTOM_ID: sec-elm
+  :END:
+
+To start a development environment do
+=nix-shell -p elmPackages.elm elmPackages.elm-format=
+
+To update Elm compiler, see
+=nixpkgs/pkgs/development/compilers/elm/README.md=.
+
+To package Elm applications,
+[[https://github.com/hercules-ci/elm2nix#elm2nix][read about elm2nix]].
diff --git a/doc/builders/packages/elm.xml b/doc/builders/packages/elm.xml
deleted file mode 100644
index a067f6c7c70e..000000000000
--- a/doc/builders/packages/elm.xml
+++ /dev/null
@@ -1,17 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-elm">
- <title>Elm</title>
-
- <para>
-  To start a development environment do <command>nix-shell -p elmPackages.elm elmPackages.elm-format</command>
- </para>
-
- <para>
-  To update Elm compiler, see <filename>nixpkgs/pkgs/development/compilers/elm/README.md</filename>.
- </para>
-
- <para>
-  To package Elm applications, <link xlink:href="https://github.com/hercules-ci/elm2nix#elm2nix">read about elm2nix</link>.
- </para>
-</section>
