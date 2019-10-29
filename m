From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:38 +0000
Message-ID: <72244.patch.8c48554d543f@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/8c48554d543ff872a5b9760ad99ae9488da017ef
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/opengl.org | 13 +++++++++++++
 doc/builders/packages/opengl.xml |  9 ---------
 2 files changed, 13 insertions(+), 9 deletions(-)
 create mode 100644 doc/builders/packages/opengl.org
 delete mode 100644 doc/builders/packages/opengl.xml

diff --git a/doc/builders/packages/opengl.org b/doc/builders/packages/opengl.org
new file mode 100644
index 000000000000..9c7e2a33beb1
--- /dev/null
+++ b/doc/builders/packages/opengl.org
@@ -0,0 +1,13 @@
+* OpenGL
+  :PROPERTIES:
+  :CUSTOM_ID: sec-opengl
+  :END:
+
+Packages that use OpenGL have NixOS desktop as their primary target. The
+current solution for loading the GPU-specific drivers is based on
+=libglvnd= and looks for the driver implementation in =LD_LIBRARY_PATH=.
+If you are using a non-NixOS GNU/Linux/X11 desktop with free software
+video drivers, consider launching OpenGL-dependent programs from Nixpkgs
+with Nixpkgs versions of =libglvnd= and =mesa_drivers= in
+=LD_LIBRARY_PATH=. For proprietary video drivers you might have luck
+with also adding the corresponding video driver package.
diff --git a/doc/builders/packages/opengl.xml b/doc/builders/packages/opengl.xml
deleted file mode 100644
index 5f4433a28844..000000000000
--- a/doc/builders/packages/opengl.xml
+++ /dev/null
@@ -1,9 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-opengl">
- <title>OpenGL</title>
-
- <para>
-  Packages that use OpenGL have NixOS desktop as their primary target. The current solution for loading the GPU-specific drivers is based on <literal>libglvnd</literal> and looks for the driver implementation in <literal>LD_LIBRARY_PATH</literal>. If you are using a non-NixOS GNU/Linux/X11 desktop with free software video drivers, consider launching OpenGL-dependent programs from Nixpkgs with Nixpkgs versions of <literal>libglvnd</literal> and <literal>mesa_drivers</literal> in <literal>LD_LIBRARY_PATH</literal>. For proprietary video drivers you might have luck with also adding the corresponding video driver package.
- </para>
-</section>
