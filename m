From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Introduce dockerTools.buildNixShellImage
Date: Fri, 31 Jan 2020 19:07:22 +0000
Message-ID: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
In-Reply-To: <78967@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967/commits/1d8ecd8c6925ea9a1a279742f1b5b35258ae91be
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/dockertools.xml   | 119 ++++++++++++++++++++++++++
 pkgs/build-support/docker/default.nix |  95 ++++++++++++++++++++
 2 files changed, 214 insertions(+)

diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
index d881e712a041..ec8d9588350c 100644
--- a/doc/builders/images/dockertools.xml
+++ b/doc/builders/images/dockertools.xml
@@ -496,4 +496,123 @@ buildImage {
    Creating base files like <literal>/etc/passwd</literal> or <literal>/etc/login.defs</literal> is necessary for shadow-utils to manipulate users and groups.
   </para>
  </section>
+ <section xml:id="ssec-pkgs-dockerTools-buildNixShellImage">
+  <title>buildNixShellImage</title>
+
+  <para>
+    Create a Docker image that sets up the environment to build a derivation, similar to a <command>nix-shell</command> environment.
+    If the derivation is fully buildable (i.e. <command>nix-build</command> can be used on it), running <command>genericBuild</command> inside such a Docker container
+    will also build it, with all outputs ending up in <filename>/home/outputs</filename>.
+  </para>
+
+  <variablelist>
+   <varlistentry>
+    <term>
+     <varname>name</varname>
+    </term>
+    <listitem>
+     <para>
+      The name of the resulting image.
+     </para>
+    </listitem>
+   </varlistentry>
+
+   <varlistentry>
+    <term>
+     <varname>drv</varname>
+    </term>
+    <listitem>
+     <para>
+      The derivation whose build environment should be available in the image.
+     </para>
+    </listitem>
+   </varlistentry>
+
+   <varlistentry>
+    <term>
+     <varname>tag</varname> <emphasis>optional</emphasis>
+    </term>
+    <listitem>
+     <para>
+      Tag of the generated image.
+     </para>
+     <para>
+      <emphasis>Default:</emphasis> the output path's hash
+     </para>
+    </listitem>
+   </varlistentry>
+
+   <varlistentry>
+    <term>
+     <varname>extraPackages</varname> <emphasis>optional</emphasis>
+    </term>
+    <listitem>
+     <para>
+      A list of packages that should be added to the build environment. This is useful for additional
+      debugging/development tools like <literal>vim</literal> or <literal>strace</literal>.
+      Note that the derivation's <literal>nativeBuildInputs</literal> can also be used for this purpose.
+     </para>
+     <para>
+      <emphasis>Default:</emphasis> <literal>[]</literal>
+     </para>
+    </listitem>
+   </varlistentry>
+
+   <varlistentry>
+    <term>
+     <varname>extraInit</varname> <emphasis>optional</emphasis>
+    </term>
+    <listitem>
+     <para>
+      Extra bash commands to run just after the image is started.
+      Note that the derivation's <literal>shellHook</literal> can also be used for this purpose.
+     </para>
+     <para>
+      <emphasis>Default:</emphasis> <literal>""</literal>
+     </para>
+    </listitem>
+   </varlistentry>
+  </variablelist>
+  <section xml:id="ssec-pkgs-dockerTools-buildNixShellImage-example">
+    <title>Building <literal>pkgs.hello</literal></title>
+
+    <para>
+     The following shows how to build the <literal>pkgs.hello</literal> package inside a Docker container built with <literal>buildNixShellImage</literal>.
+    </para>
+    <example xml:id='ex-dockerTools-buildNixShellImage'>
+    <title>Nix expression for a Docker image to build <literal>pkgs.hello</literal></title>
+<programlisting>
+with import &lt;nixpkgs&gt; {};
+dockerTools.buildNixShellImage {
+  name = "hello";
+  drv = hello;
+}
+</programlisting>
+    </example>
+    <para>
+      Now to build, load and run the image:
+    </para>
+<screen><![CDATA[
+$ nix-build hello.nix
+these derivations will be built:
+[...]
+Finished.
+/nix/store/2irs3yciz5pvi8r63bd0w16wnynx4l7b-docker-image-hello-env.tar.gz
+$ docker load -i result
+506c9779afde: Loading layer  10.24kB/10.24kB
+[...]
+96557dcba6be: Loading layer  10.24kB/10.24kB
+Loaded image: hello-env:2irs3yciz5pvi8r63bd0w16wnynx4l7b
+$ docker run -it hello-env:2irs3yciz5pvi8r63bd0w16wnynx4l7b
+bash-4.4$ genericBuild
+unpacking sources
+unpacking source archive /nix/store/3x7dwzq014bblazs7kq20p9hyzz0qh8g-hello-2.10.tar.gz
+[...]
+patching script interpreter paths in /home/outputs/out
+checking for references to /tmp/ in /home/outputs/out...
+bash-4.4$ $out/bin/hello
+Hello, world!
+]]></screen>
+  </section>
+ </section>
 </section>
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index fda7923fbc05..1d3e1087876d 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -4,6 +4,8 @@
   cacert,
   callPackage,
   closureInfo,
+  writeShellScript,
+  writeShellScriptBin,
   coreutils,
   docker,
   e2fsprogs,
@@ -18,6 +20,7 @@
   pigz,
   rsync,
   runCommand,
+  runCommandNoCC,
   runtimeShell,
   shadow,
   skopeo,
@@ -866,4 +869,96 @@ rec {
         makeWrapper ${streamScript} $out --add-flags ${conf}
       '';
     in result;
+
+  # This function builds a docker image that behaves like a nix-shell
+  buildNixShellImage =
+    # Use the environment of this derivation
+    { name ? drv.name + "-env"
+    , drv
+    , tag ? null
+    # Files to put on the image (a nix store path or list of paths).
+    , contents ? []
+    # uid/gid to run as inside the container
+    # Some compilers don't like to run as root
+    , uid ? 1000, gid ? 1000
+  }:
+    assert lib.assertMsg (! (drv.__structuredAttrs or false))
+      "buildNixShellImage does not work with the derivation ${drv.drvPath} because it uses __structuredAttrs";
+    let
+
+      # A mapping from output name to the nix store path where they should end up
+      outputPaths = lib.genAttrs drv.outputs (output: builtins.unsafeDiscardStringContext drv.${output}.outPath);
+
+      # Additional binaries available in this image, both as the initial
+      # command of the arguments, and within a bash
+      binaryPath = lib.makeBinPath [ bashInteractive builder coreutils ];
+
+      setupPackage = runCommandNoCC "setup" {
+        # Mimics a standard nix-shell
+        rc = ''
+          source $stdenv/setup
+          set +e
+          runHook shellHook
+          export PATH=$PATH:${binaryPath}
+        '';
+        passAsFile = [ "rc" ];
+      } ''
+        mkdir -p $out/{etc/ssl/certs,tmp,bin,usr/bin,home/user/{outputs,build}}
+        ln -s ${bashInteractive}/bin/sh $out/bin/sh
+        ln -s ${coreutils}/bin/env $out/usr/bin/env
+        cp "$rcPath" $out/home/user/.bashrc
+        ln -s "${cacert}/etc/ssl/certs/ca-bundle.crt" $out/etc/ssl/certs/ca-certificates.crt
+
+        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (name: path: ''
+          ln -s ${path} $out/home/user/outputs/${name}
+        '') outputPaths)}
+      '';
+
+      # Support for passAsFile
+      passAsFiles = lib.listToAttrs (map (attr:
+        lib.nameValuePair "${attr}Path" (writeText "pass-as-text-${attr}" drv.drvAttrs.${attr})
+      ) (drv.drvAttrs.passAsFile or []));
+
+      # We can't just use `toString` on all derivation attributes because that
+      # would not put path literals in the closure. So we explicitly copy
+      # those into the store here
+      stringValue = value: if builtins.typeOf value == "path" then "${value}"
+        else if builtins.isList value then toString (map stringValue value)
+        else toString value;
+
+      # Environment variables set in the image
+      envVars = lib.mapAttrs (name: stringValue) drv.drvAttrs // outputPaths // passAsFiles // {
+        # These are needed for stdenv setup to work
+        NIX_STORE = storeDir;
+        NIX_BUILD_TOP = "/home/user/build";
+
+        HOME = "/home/user";
+        TMPDIR = "/tmp";
+        PATH = binaryPath;
+      };
+
+      # A binary that calls the command to build the derivation
+      builder = writeShellScriptBin "buildDerivation" ''
+        exec ${lib.escapeShellArg (stringValue drv.drvAttrs.builder)} ${lib.escapeShellArgs (map stringValue drv.drvAttrs.args)}
+      '';
+
+    in buildLayeredImage {
+      inherit name tag;
+      contents = [ setupPackage ] ++ contents;
+      extraCommands = ''
+        # Creating nix/store here allows the user to write to it
+        # Which is necessary for the derivation output paths
+        mkdir -p ${lib.removePrefix "/" storeDir}
+      '';
+
+      # Run this image as the given uid/gid
+      config.User = "${toString uid}:${toString gid}";
+      # Set the owner of the files to that user as well
+      inherit uid gid;
+
+      # By default just starts a shell
+      config.Cmd = [ "bash" ];
+      config.WorkingDir = "/home/user";
+      config.Env = lib.mapAttrsToList (name: value: "${name}=${value}") envVars;
+    };
 }
