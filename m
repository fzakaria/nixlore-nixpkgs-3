From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:23 +0000
Message-ID: <72244.patch.3dc9076a9a62@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/3dc9076a9a6279bb186528520cfc68ef1c638678
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/ocitools.org | 57 +++++++++++++++++++++++++++++
 doc/builders/images/ocitools.xml | 62 --------------------------------
 2 files changed, 57 insertions(+), 62 deletions(-)
 create mode 100644 doc/builders/images/ocitools.org
 delete mode 100644 doc/builders/images/ocitools.xml

diff --git a/doc/builders/images/ocitools.org b/doc/builders/images/ocitools.org
new file mode 100644
index 000000000000..a9d45a3ebf5f
--- /dev/null
+++ b/doc/builders/images/ocitools.org
@@ -0,0 +1,57 @@
+* pkgs.ociTools
+  :PROPERTIES:
+  :CUSTOM_ID: sec-pkgs-ociTools
+  :END:
+
+=pkgs.ociTools= is a set of functions for creating containers according
+to the [[https://github.com/opencontainers/runtime-spec][OCI container
+specification v1.0.0]]. Beyond that it makes no assumptions about the
+container runner you choose to use to run the created container.
+
+** buildContainer
+   :PROPERTIES:
+   :CUSTOM_ID: ssec-pkgs-ociTools-buildContainer
+   :END:
+
+This function creates a simple OCI container that runs a single command
+inside of it. An OCI container consists of a =config.json= and a rootfs
+directory.The nix store of the container will contain all referenced
+dependencies of the given command.
+
+The parameters of =buildContainer= with an example value are described
+below:
+
+#+BEGIN_EXAMPLE
+  buildContainer {
+    args = [ (with pkgs; writeScript "run.sh" ''
+      #!${bash}/bin/bash
+      ${coreutils}/bin/exec ${bash}/bin/bash
+    '').outPath ]; 
+
+    mounts = {
+      "/data" = {
+        type = "none";
+        source = "/var/lib/mydata";
+        options = [ "bind" ];
+      };
+    };
+
+    readonly = false; 
+  }
+
+      
+#+END_EXAMPLE
+
+- =args= specifies a set of arguments to run inside the container. This
+  is the only required argument for =buildContainer=. All referenced
+  packages inside the derivation will be made available inside the
+  container
+
+- =mounts= specifies additional mount points chosen by the user. By
+  default only a minimal set of necessary filesystems are mounted into
+  the container (e.g procfs, cgroupfs)
+
+- =readonly= makes the container's rootfs read-only if it is set to
+  true. The default value is false =false=.
+
+
diff --git a/doc/builders/images/ocitools.xml b/doc/builders/images/ocitools.xml
deleted file mode 100644
index f61075b242f8..000000000000
--- a/doc/builders/images/ocitools.xml
+++ /dev/null
@@ -1,62 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-pkgs-ociTools">
- <title>pkgs.ociTools</title>
-
- <para>
-  <varname>pkgs.ociTools</varname> is a set of functions for creating containers according to the <link xlink:href="https://github.com/opencontainers/runtime-spec">OCI container specification v1.0.0</link>. Beyond that it makes no assumptions about the container runner you choose to use to run the created container.
- </para>
-
- <section xml:id="ssec-pkgs-ociTools-buildContainer">
-  <title>buildContainer</title>
-
-  <para>
-   This function creates a simple OCI container that runs a single command inside of it. An OCI container consists of a <varname>config.json</varname> and a rootfs directory.The nix store of the container will contain all referenced dependencies of the given command.
-  </para>
-
-  <para>
-   The parameters of <varname>buildContainer</varname> with an example value are described below:
-  </para>
-
-  <example xml:id='ex-ociTools-buildContainer'>
-   <title>Build Container</title>
-<programlisting>
-buildContainer {
-  args = [ (with pkgs; writeScript "run.sh" ''
-    #!${bash}/bin/bash
-    ${coreutils}/bin/exec ${bash}/bin/bash
-  '').outPath ]; <co xml:id='ex-ociTools-buildContainer-1' />
-
-  mounts = {
-    "/data" = {
-      type = "none";
-      source = "/var/lib/mydata";
-      options = [ "bind" ];
-    };
-  };<co xml:id='ex-ociTools-buildContainer-2' />
-
-  readonly = false; <co xml:id='ex-ociTools-buildContainer-3' />
-}
-
-    </programlisting>
-   <calloutlist>
-    <callout arearefs='ex-ociTools-buildContainer-1'>
-     <para>
-      <varname>args</varname> specifies a set of arguments to run inside the container. This is the only required argument for <varname>buildContainer</varname>. All referenced packages inside the derivation will be made available inside the container
-     </para>
-    </callout>
-    <callout arearefs='ex-ociTools-buildContainer-2'>
-     <para>
-      <varname>mounts</varname> specifies additional mount points chosen by the user. By default only a minimal set of necessary filesystems are mounted into the container (e.g procfs, cgroupfs)
-     </para>
-    </callout>
-    <callout arearefs='ex-ociTools-buildContainer-3'>
-     <para>
-      <varname>readonly</varname> makes the container's rootfs read-only if it is set to true. The default value is false <literal>false</literal>.
-     </para>
-    </callout>
-   </calloutlist>
-  </example>
- </section>
-</section>
