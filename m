From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] sal: reorganization, add basic documentation
Date: Sat, 06 Dec 2014 17:48:09 +0000
Message-ID: <5246.patch.327ef341ec8f@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/327ef341ec8fcb316e1ddb73453f3f878fb2c947
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 services/assertions.nix                       |  59 ---
 services/doc/about.xml                        |  26 ++
 services/doc/default.nix                      |  42 ++
 services/doc/manual.xml                       |  21 +
 services/doc/style.css                        | 255 +++++++++++++
 services/lib/assertions.nix                   |  59 +++
 services/lib/service-config.nix               | 360 ++++++++++++++++++
 services/lib/services.nix                     | 215 +++++++++++
 services/module-list.nix                      |   2 +-
 services/process-managers/docker/module.nix   |   2 +-
 .../process-managers/supervisor/module.nix    |   2 +-
 services/service-config.nix                   | 360 ------------------
 services/services.nix                         | 215 -----------
 13 files changed, 981 insertions(+), 637 deletions(-)
 delete mode 100644 services/assertions.nix
 create mode 100644 services/doc/about.xml
 create mode 100644 services/doc/default.nix
 create mode 100644 services/doc/manual.xml
 create mode 100644 services/doc/style.css
 create mode 100644 services/lib/assertions.nix
 create mode 100644 services/lib/service-config.nix
 create mode 100644 services/lib/services.nix
 delete mode 100644 services/service-config.nix
 delete mode 100644 services/services.nix

diff --git a/services/assertions.nix b/services/assertions.nix
deleted file mode 100644
index 838e2a430b87..000000000000
--- a/services/assertions.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ config, lib, ... }:
-
-with lib;
-
-let
-  assertionOptions = {
-    assertion = mkOption {
-      default = true;
-      description = "What to assert.";
-      type = types.bool;
-    };
-
-    message = mkOption {
-      default = "";
-      description = "Message to show on failed assertion.";
-      type = types.str;
-    };
-  };
-
-in {
-  options = {
-
-    assertions = mkOption {
-      type = types.listOf types.optionSet;
-      internal = true;
-      default = [];
-      options = [ assertionOptions ];
-      example = [ { assertion = false; message = "you can't enable this for that reason"; } ];
-      apply = assertions: {
-        outPath = assertions;
-        check = res: let
-          failed = map (x: x.message) (filter (x: !x.assertion) assertions);
-        in if [] == failed then res else
-          throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failed)}";
-      };
-      description = ''
-        This option allows modules to express conditions that must
-        hold for the evaluation of the system configuration to
-        succeed, along with associated error messages for the user.
-      '';
-    };
-
-    warnings = mkOption {
-      internal = true;
-      default = [];
-      type = types.listOf types.string;
-      example = [ "The `foo' service is deprecated and will go away soon!" ];
-      apply = warnings: {
-        outPath = warnings;
-        print = res: fold (w: x: builtins.trace "^[[1;31mwarning: ${w}^[[0m" x) res warnings;
-      };
-      description = ''
-        This option allows modules to show warnings to users during
-        the evaluation of the system configuration.
-      '';
-    };
-
-  };
-}
diff --git a/services/doc/about.xml b/services/doc/about.xml
new file mode 100644
index 000000000000..dffcdd9dd566
--- /dev/null
+++ b/services/doc/about.xml
@@ -0,0 +1,26 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xml:id="chap-introduction">
+
+<title>What are nix services?</title>
+
+<para>Nix services is abstraction of services for different process managers
+based on nix package manager and nixos. It does that by graceful
+degradation of service behaviour depending on the capabilities of the
+underlying process managers. It provides several key features:</para>
+
+<para>
+<orderedlist>
+
+  <listitem><para>Portable service definitions.</para></listitem>
+  <listitem><para>Graceful degradation of service behavior depending on the
+  capabilities of the underlying process managers.</para></listitem>
+  <listitem><para>Resource tracking and creation for services.</para></listitem>
+  <listitem><para>Interation with nixos.</para></listitem>
+  <listitem><para>Support for multiple process managers including distributed
+  process managers (eg. docker, kubernetes)</para></listitem>
+
+</orderedlist>
+</para>
+
+</chapter>
diff --git a/services/doc/default.nix b/services/doc/default.nix
new file mode 100644
index 000000000000..144744fefa43
--- /dev/null
+++ b/services/doc/default.nix
@@ -0,0 +1,42 @@
+with import ./../../default.nix { };
+with lib;
+
+stdenv.mkDerivation {
+  name = "nix-services-manual";
+
+  sources = sourceFilesBySuffices ./. [".xml"];
+
+  buildInputs = [ libxml2 libxslt ];
+
+  xsltFlags = ''
+    --param section.autolabel 1
+    --param section.label.includes.component.label 1
+    --param html.stylesheet 'style.css'
+    --param xref.with.number.and.title 1
+    --param toc.section.depth 3
+    --param admon.style '''
+    --param callout.graphics.extension '.gif'
+  '';
+
+  buildCommand = ''
+    ln -s $sources/*.xml . # */
+
+    echo ${nixpkgsVersion} > .version
+
+    xmllint --noout --nonet --xinclude --noxincludenode \
+      --relaxng ${docbook5}/xml/rng/docbook/docbook.rng \
+      manual.xml
+
+    dst=$out/share/doc/nixpkgs
+    mkdir -p $dst
+    xsltproc $xsltFlags --nonet --xinclude \
+      --output $dst/manual.html \
+      ${docbook5_xsl}/xml/xsl/docbook/xhtml/docbook.xsl \
+      ./manual.xml
+
+    cp ${./style.css} $dst/style.css
+
+    mkdir -p $out/nix-support
+    echo "doc manual $dst manual.html" >> $out/nix-support/hydra-build-products
+  '';
+}
diff --git a/services/doc/manual.xml b/services/doc/manual.xml
new file mode 100644
index 000000000000..99fd30ab382e
--- /dev/null
+++ b/services/doc/manual.xml
@@ -0,0 +1,21 @@
+<book xmlns="http://docbook.org/ns/docbook"
+      xmlns:xi="http://www.w3.org/2001/XInclude">
+
+  <info>
+
+    <title>Nix services manual</title>
+
+    <subtitle>Version <xi:include href=".version" parse="text" /></subtitle>
+
+  </info>
+
+  <xi:include href="about.xml" />
+  <!--<xi:include href="quick-start.xml" />
+  <xi:include href="stdenv.xml" />
+  <xi:include href="meta.xml" />
+  <xi:include href="language-support.xml" />
+  <xi:include href="package-notes.xml" />
+  <xi:include href="coding-conventions.xml" />
+  <xi:include href="contributing.xml" />-->
+
+</book>
diff --git a/services/doc/style.css b/services/doc/style.css
new file mode 100644
index 000000000000..ac76a64bbb21
--- /dev/null
+++ b/services/doc/style.css
@@ -0,0 +1,255 @@
+/* Copied from http://bakefile.sourceforge.net/, which appears
+   licensed under the GNU GPL. */
+
+
+/***************************************************************************
+                             Basic headers and text:
+ ***************************************************************************/
+
+body
+{
+    font-family: "Nimbus Sans L", sans-serif;
+    background: white;
+    margin: 2em 1em 2em 1em;
+}
+
+h1, h2, h3, h4
+{
+    color: #005aa0;
+}
+
+h1 /* title */
+{
+    font-size: 200%;
+}
+
+h2 /* chapters, appendices, subtitle */
+{
+    font-size: 180%;
+}
+
+/* Extra space between chapters, appendices. */
+div.chapter > div.titlepage h2, div.appendix > div.titlepage h2 
+{ 
+    margin-top: 1.5em;
+}
+
+div.section > div.titlepage h2 /* sections */
+{
+    font-size: 150%;
+    margin-top: 1.5em;
+}
+
+h3 /* subsections */
+{
+    font-size: 125%;
+}
+
+div.simplesect h2
+{
+    font-size: 110%;
+}
+
+div.appendix h3
+{
+    font-size: 150%;
+    margin-top: 1.5em;
+}
+
+div.refnamediv h2, div.refsynopsisdiv h2, div.refsection h2 /* refentry parts */
+{
+    margin-top: 1.4em;
+    font-size: 125%;
+}
+
+div.refsection h3
+{
+    font-size: 110%;
+}
+
+
+/***************************************************************************
+                               Examples:
+ ***************************************************************************/
+
+div.example
+{
+    border: 1px solid #b0b0b0;
+    padding: 6px 6px;
+    margin-left: 1.5em;
+    margin-right: 1.5em;
+    background: #f4f4f8;
+    border-radius: 0.4em;
+    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
+}
+
+div.example p.title
+{
+    margin-top: 0em;
+}
+
+div.example pre
+{
+    box-shadow: none;
+}
+
+
+/***************************************************************************
+                            Screen dumps:
+ ***************************************************************************/
+
+pre.screen, pre.programlisting
+{
+    border: 1px solid #b0b0b0;
+    padding: 3px 3px;
+    margin-left: 1.5em;
+    margin-right: 1.5em;
+    color: #600000;
+    background: #f4f4f8;
+    font-family: monospace;
+    border-radius: 0.4em;
+    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
+}
+
+div.example pre.programlisting
+{
+    border: 0px;
+    padding: 0 0;
+    margin: 0 0 0 0;
+}
+
+
+/***************************************************************************
+                               Notes, warnings etc:
+ ***************************************************************************/
+
+.note, .warning
+{
+    border: 1px solid #b0b0b0;
+    padding: 3px 3px;
+    margin-left: 1.5em;
+    margin-right: 1.5em;
+    margin-bottom: 1em;
+    padding: 0.3em 0.3em 0.3em 0.3em;
+    background: #fffff5;
+    border-radius: 0.4em;
+    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
+}
+
+div.note, div.warning
+{
+    font-style: italic;
+}
+
+div.note h3, div.warning h3
+{
+    color: red;
+    font-size: 100%;
+    padding-right: 0.5em;
+    display: inline;
+}
+
+div.note p, div.warning p
+{
+    margin-bottom: 0em;
+}
+
+div.note h3 + p, div.warning h3 + p
+{
+    display: inline;
+}
+
+div.note h3
+{
+    color: blue;
+    font-size: 100%;
+}
+
+div.navfooter *
+{
+    font-size: 90%;
+}
+
+
+/***************************************************************************
+                        Links colors and highlighting: 
+ ***************************************************************************/
+
+a { text-decoration: none; }
+a:hover { text-decoration: underline; }
+a:link { color: #0048b3; }
+a:visited { color: #002a6a; }
+
+
+/***************************************************************************
+                              Table of contents:
+ ***************************************************************************/
+
+div.toc
+{
+    font-size: 90%;
+}
+
+div.toc dl
+{
+    margin-top: 0em;
+    margin-bottom: 0em;
+}
+
+
+/***************************************************************************
+                               Special elements:
+ ***************************************************************************/
+
+tt, code
+{
+    color: #400000;
+}
+
+.term
+{
+    font-weight: bold;
+    
+}
+
+div.variablelist dd p, div.glosslist dd p
+{
+    margin-top: 0em;
+}
+
+div.variablelist dd, div.glosslist dd
+{
+    margin-left: 1.5em;
+}
+
+div.glosslist dt
+{
+    font-style: italic;
+}
+
+.varname
+{
+    color: #400000;
+}
+
+span.command strong
+{
+    font-weight: normal;
+    color: #400000;
+}
+
+div.calloutlist table
+{
+    box-shadow: none;
+}
+
+table
+{
+    border-collapse: collapse;
+    box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
+}
+
+div.affiliation
+{
+    font-style: italic;
+}
\ No newline at end of file
diff --git a/services/lib/assertions.nix b/services/lib/assertions.nix
new file mode 100644
index 000000000000..838e2a430b87
--- /dev/null
+++ b/services/lib/assertions.nix
@@ -0,0 +1,59 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+  assertionOptions = {
+    assertion = mkOption {
+      default = true;
+      description = "What to assert.";
+      type = types.bool;
+    };
+
+    message = mkOption {
+      default = "";
+      description = "Message to show on failed assertion.";
+      type = types.str;
+    };
+  };
+
+in {
+  options = {
+
+    assertions = mkOption {
+      type = types.listOf types.optionSet;
+      internal = true;
+      default = [];
+      options = [ assertionOptions ];
+      example = [ { assertion = false; message = "you can't enable this for that reason"; } ];
+      apply = assertions: {
+        outPath = assertions;
+        check = res: let
+          failed = map (x: x.message) (filter (x: !x.assertion) assertions);
+        in if [] == failed then res else
+          throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failed)}";
+      };
+      description = ''
+        This option allows modules to express conditions that must
+        hold for the evaluation of the system configuration to
+        succeed, along with associated error messages for the user.
+      '';
+    };
+
+    warnings = mkOption {
+      internal = true;
+      default = [];
+      type = types.listOf types.string;
+      example = [ "The `foo' service is deprecated and will go away soon!" ];
+      apply = warnings: {
+        outPath = warnings;
+        print = res: fold (w: x: builtins.trace "^[[1;31mwarning: ${w}^[[0m" x) res warnings;
+      };
+      description = ''
+        This option allows modules to show warnings to users during
+        the evaluation of the system configuration.
+      '';
+    };
+
+  };
+}
diff --git a/services/lib/service-config.nix b/services/lib/service-config.nix
new file mode 100644
index 000000000000..595570f6c0ba
--- /dev/null
+++ b/services/lib/service-config.nix
@@ -0,0 +1,360 @@
+{ config, lib }:
+
+with lib;
+
+rec {
+
+  commonOptions = {
+
+    description = mkOption {
+      default = "";
+      type = types.str;
+      description = "Description of the sal unit.";
+    };
+
+    extra = mkOption {
+      default = {};
+      type = types.attrsOf types.attrs;
+      description = ''
+        Per process manager extra options passed to each sal unit.
+      '';
+    };
+
+  };
+
+  commandOptions = {
+    command = mkOption {
+      default = "";
+      type = types.str;
+      description = "Command to execute.";
+    };
+
+    script = mkOption {
+      default = "";
+      type = types.lines;
+      description = "Script to execute.";
+    };
+
+    privileged = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Run command as privileged.";
+    };
+
+    timeout = mkOption {
+      default = 30;
+      type = types.int;
+      description = "Command timeout.";
+    };
+  };
+
+  startOptions = commandOptions // {
+    processName = mkOption {
+      default = "";
+      type = types.str;
+      description = "Name of the process when running command.";
+    };
+  };
+
+  stopOptions = commandOptions // {
+    stopSignal = mkOption {
+      default = "TERM";
+      type = types.either types.str types.int;
+      description = "Signal to stop service.";
+    };
+
+    stopMode = mkOption {
+      default = "group";
+      type = types.enum ["process" "group" "mixed"];
+      description = "Specifies how processes shall be stopped.";
+    };
+  };
+
+  dataContainerOptions = { name, config, ... }: {
+    options = commonOptions // {
+
+      name = mkOption {
+        default = "";
+        type = types.str;
+        description = "Name of data container.";
+      };
+
+      type = mkOption {
+        default = "lib";
+        type = types.enum ["db" "lib" "log" "run" "spool"];
+        description = "Type of data container.";
+      };
+
+      mode = mkOption {
+        default = "600";
+        type = types.str;
+        description = "File mode for data container";
+      };
+
+      user = mkOption {
+        default = "";
+        type = types.str;
+        description = "Data container user.";
+      };
+
+      group = mkOption {
+        default = "";
+        type = types.str;
+        description = "Data container group.";
+      };
+
+    };
+
+    config = {
+      name = mkDefault name;
+    };
+
+  };
+
+  socketOptions = commonOptions // {
+    listen = mkOption {
+      type = types.str;
+      example = "0.0.0.0:993";
+      description = "Address or file where socket should listen.";
+    };
+
+    type = mkOption {
+      type = types.enum ["inet" "inet6" "unix"];
+      description = "Type of listening socket";
+    };
+
+    mode = mkOption {
+      default = "600";
+      type = types.str;
+      description = "File mode for socker";
+    };
+
+    user = mkOption {
+      default = "";
+      type = types.str;
+      description = "Socket owner user.";
+    };
+
+    group = mkOption {
+      default = "";
+      type = types.str;
+      description = "Socket owner group.";
+    };
+  };
+
+  serviceOptions =  { name, config, ... }: {
+    options = commonOptions // {
+      name = mkOption {
+        type = types.str;
+        description = ''
+          The name of the service.
+        '';
+      };
+
+      platforms = mkOption {
+        default = [];
+        type = types.listOf types.str;
+        description = ''
+          List of supported service platforms.
+        '';
+      };
+
+      type = mkOption {
+        default = "simple";
+        type = types.enum ["simple" "one-shot" "forking"];
+        description = "Type of serivce.";
+      };
+
+      environment = mkOption {
+        default = {};
+        type = types.attrsOf (types.either types.str types.package);
+        example = { PATH = "/foo/bar/bin"; LANG = "nl_NL.UTF-8"; };
+        description = "Environment variables passed to the service's processes.";
+      };
+
+      path = mkOption {
+        default = [];
+        description = ''
+          Packages added to the service's <envar>PATH</envar>
+          environment variable.  Both the <filename>bin</filename>
+          and <filename>sbin</filename> subdirectories of each
+          package are added.
+        '';
+      };
+
+      pidFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          Service PID file path.
+        '';
+      };
+
+      user = mkOption {
+        default = "";
+        type = types.str;
+        description = "Run service under speciffic user.";
+      };
+
+      group = mkOption {
+        default = "";
+        type = types.str;
+        description = "Run service under speciffic group.";
+      };
+
+      start = mkOption {
+        default = {};
+        type = types.nullOr types.optionSet;
+        options = [ startOptions ];
+        description = "Command to start service";
+      };
+
+      stop = mkOption {
+        default = {};
+        type = types.nullOr types.optionSet;
+        options = [ stopOptions ];
+        description = "Command to stop service";
+      };
+
+      reload = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to reload service";
+      };
+
+      preStart = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to execute before service start.";
+      };
+
+      postStart = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to execute after service start.";
+      };
+
+      postStop = mkOption {
+        default = null;
+        type = types.nullOr types.optionSet;
+        options = [ commandOptions ];
+        description = "Command to execute after service stop.";
+      };
+
+      workingDirectory = mkOption {
+        default = null;
+        type = types.nullOr types.path;
+        description = "Service working directory.";
+      };
+
+      restart = mkOption (let
+        restartConditions = ["success" "failure" "changed"];
+      in {
+        default = ["changed"];
+        apply = value:
+          if isList value then value else
+          if value == "allways" then restartConditions
+          else [value "changed"];
+        type = types.uniq (
+          types.either
+            (types.enum (restartConditions ++ ["allways"]))
+            (types.listOf (types.enum restartConditions))
+        );
+        description = ''
+          Conditions when to restart a service. If value is a list
+          it must contain one of "success", "failure" and "changed" values.
+          If value is a string, it must be one of "sucess", "failure" or
+          "allways". At the same time if value is a string "changed" condition
+          is allways applied.
+        '';
+      });
+
+      exitCodes = mkOption {
+        default = [0 1 2 15 13];
+        type = types.listOf types.int;
+        description = "List of exit codes.";
+      };
+
+      requires = {
+        services = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          description = ''
+            List of service dependencies.
+          '';
+        };
+
+        sockets = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          description = ''
+            List of socket names required by service.
+          '';
+        };
+
+        dataContainers = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          description = ''
+            List of data container names required by service.
+          '';
+        };
+
+        ports = mkOption {
+          default = [];
+          type = types.listOf (types.either types.int types.attrs);
+          apply = ports: map (el:
+            if isInt el then {number = el; type = "tcp";} else el
+          ) ports;
+          example = [ 80 {number = 53; type = "udp";} ];
+          description = ''
+            List of free ports required by service.
+          '';
+        };
+
+        strictUsersAndGroups = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Requires that service must run under speciffic user and group
+            speciffied with user and group parameter. This is for services where
+            user and group can't be changed.
+          '';
+        };
+
+        dropPrivileges = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether service requires that it's phases are run with dropped
+            privileges. This is required by some services, which cannot run as
+            privileged(as root).
+          '';
+        };
+
+        networking = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether service requires networking.
+          '';
+        };
+
+        displayManager = mkOption {
+          default = false;
+          type = types.bool;
+          description = ''
+            Whether service requires display manager.
+          '';
+        };
+      };
+    };
+
+    config = {
+      name = mkDefault name;
+    };
+  };
+}
diff --git a/services/lib/services.nix b/services/lib/services.nix
new file mode 100644
index 000000000000..bd0cf1bd4a28
--- /dev/null
+++ b/services/lib/services.nix
@@ -0,0 +1,215 @@
+{ config, options, lib, pkgs,  ... }:
+
+with lib;
+with import ./service-config.nix { inherit config lib; };
+
+let
+  pm = config.sal.processManager;
+
+  serviceConfig = { name, config, ... }: {
+    config = mkMerge [
+      {
+        path = [
+          pkgs.coreutils
+          pkgs.findutils
+          pkgs.gnugrep
+          pkgs.gnused
+        ] ++ pm.extraPath;
+      }
+    ];
+  };
+
+in {
+  options = {
+    sal.services = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ serviceOptions serviceConfig ];
+      description = "Definition of sal services.";
+    };
+
+    sal.sockets = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ socketOptions ];
+      description = "Definition of sal sockets.";
+    };
+
+    sal.dataContainers = mkOption {
+      default = {};
+      type = types.attrsOf types.optionSet;
+      options = [ dataContainerOptions ];
+      description = "Definition of sal data containers.";
+    };
+
+    sal.dataContainerPaths = mkOption {
+      default = [];
+      type = types.attrsOf types.path;
+      description = "Paths to data containers.";
+    };
+
+    sal.systemName = mkOption {
+      type = types.str;
+      description = "Name of the system sal is providing services for.";
+      example = "nixos";
+    };
+
+    sal.timeZone = mkOption {
+      default = "UTC";
+      type = types.str;
+      example = "America/New_York";
+      description = ''
+        The time zone used when displaying times and dates. See <link
+        xlink:href="https://en.wikipedia.org/wiki/List_of_tz_database_time_zones"/>
+        for a comprehensive list of possible values for this setting.
+      '';
+    };
+
+    sal.processManager.name = mkOption {
+      type = types.str;
+      description = "Name of the process manager.";
+    };
+
+    sal.processManager.supports = {
+      platforms = mkOption {
+        default = [ pkgs.lib.stdenv.system ];
+        type = types.listOf types.str;
+        description = "List of supported platforms by process manager.";
+      };
+
+      fork = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process mananager supports processes that forks themselves.";
+      };
+
+      syslog = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process manager has syslog.";
+      };
+
+      privileged = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process manager is running with system privileges.";
+      };
+
+      users = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether process manager supports user creation.";
+      };
+
+      dropPrivileges = mkOption {
+        default = config.sal.processManager.supports.users;
+        type = types.bool;
+        description = "Whether process manager can drop privileges.";
+      };
+
+      socketTypes = mkOption {
+        default = [];
+        type = types.enum ["inet" "inet6" "unix"];
+        description = "List of supported socket types";
+      };
+
+      networkNamespaces = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether services run in separated network namespaces.";
+      };
+    };
+
+    sal.processManager.envNames = mkOption {
+      default = {};
+      apply = el: mapAttrs (n: v: {outPath = v; var = "\$" + v;}) el;
+      type = types.attrsOf types.str;
+      description = ''
+        Environment variable names. If you suffix argument with .var
+        you will get environment variable in it's variable form.
+      '';
+    };
+
+    sal.processManager.extraPath = mkOption {
+      default = [];
+      type = types.listOf types.package;
+      description = ''
+        Extra packages to be put in path.
+      '';
+    };
+
+    sal.processManager.enableDefaults = mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        Whether to enable default services.
+      '';
+    };
+  };
+
+  config = {
+    sal.timeZone = mkAliasDefinitions (options.time.timeZone or {});
+
+    assertions =
+      # Check services
+      (flatten (mapAttrsToList (n: s:
+        [
+          # Check platforms
+          {
+            assertion =
+              any (p: contains p pm.supports.platforms) s.platforms;
+            message =
+              "Service ${n} is not supported on any of the platforms that ${pm.name} supports.";
+          }
+
+          # Check drop privileges
+          {
+            assertion =
+              !s.requires.dropPrivileges ||
+              (s.requires.dropPrivileges && pm.supports.dropPrivileges);
+            message =
+              "Service ${n} requires to drop privileges and ${pm.name} has no sane way to do that.";
+          }
+
+          # Check strict users and groups
+          {
+            assertion =
+              !s.requires.strictUsersAndGroups ||
+              (s.requires.strictUsersAndGroups && pm.supports.users);
+            message =
+              "Service ${n} requires strict users and groups and ${pm.name} has no users support.";
+          }
+        ] ++
+
+        # Check privileges
+        (
+          map (cmd: {
+            assertion =
+              s."${cmd}" == null ||
+              !s."${cmd}".privileged ||
+              (s."${cmd}".privileged && pm.supports.privileged);
+            message =
+              "Service ${n} command for ${cmd} can only start with systems privilges and ${pm.name} does not seem to have them";
+          })
+          ["start" "stop" "reload" "preStart" "postStart" "postStop"]
+        ) ++
+
+        # Check ports
+        (
+          map (port: mapAttrsToList (n2: s2: {
+            assertion =
+              !(contains port s2.requires.ports && !pm.supports.networkNamespaces);
+            message =
+              "Service ${n} ports clash with service ${n2} ports and ${pm.name} does not support network namespaces.";
+          }) (filterAttrs (n2: s2: s2 != s) config.sal.services)) s.requires.ports
+        )
+      ) config.sal.services)) ++
+
+      # Check sockets
+      (mapAttrsToList (n: v: [{
+        assertion = contains v.type pm.supports.socketTypes;
+        message = "Socket ${n} with type ${v.type} is not supported on ${pm.name}.";
+      }]) config.sal.sockets);
+
+  };
+}
diff --git a/services/module-list.nix b/services/module-list.nix
index 6dc5489fdcc3..a03863b81d86 100644
--- a/services/module-list.nix
+++ b/services/module-list.nix
@@ -1,5 +1,5 @@
 [
-  ./services.nix
+  ./lib/services.nix
   ./databases/mongodb.nix
   ./databases/influxdb.nix
   ./databases/postgresql.nix
diff --git a/services/process-managers/docker/module.nix b/services/process-managers/docker/module.nix
index dcfc812bee1b..dc2d9a9184ad 100644
--- a/services/process-managers/docker/module.nix
+++ b/services/process-managers/docker/module.nix
@@ -219,7 +219,7 @@ let
 
 in {
   imports = [
-    ../../assertions.nix
+    ../../lib/assertions.nix
     ../../../nixos/modules/misc/ids.nix
     ../../../nixos/modules/config/users-groups.nix
     ../../../nixos/modules/system/activation/activation-script.nix
diff --git a/services/process-managers/supervisor/module.nix b/services/process-managers/supervisor/module.nix
index 8e67c7e2b513..4eec7714ae6b 100644
--- a/services/process-managers/supervisor/module.nix
+++ b/services/process-managers/supervisor/module.nix
@@ -181,7 +181,7 @@ let
   };
 in {
   imports = [
-    ../../assertions.nix
+    ../../lib/assertions.nix
   ] ++ (import ../../module-list.nix);
 
   options = {
diff --git a/services/service-config.nix b/services/service-config.nix
deleted file mode 100644
index 595570f6c0ba..000000000000
--- a/services/service-config.nix
+++ /dev/null
@@ -1,360 +0,0 @@
-{ config, lib }:
-
-with lib;
-
-rec {
-
-  commonOptions = {
-
-    description = mkOption {
-      default = "";
-      type = types.str;
-      description = "Description of the sal unit.";
-    };
-
-    extra = mkOption {
-      default = {};
-      type = types.attrsOf types.attrs;
-      description = ''
-        Per process manager extra options passed to each sal unit.
-      '';
-    };
-
-  };
-
-  commandOptions = {
-    command = mkOption {
-      default = "";
-      type = types.str;
-      description = "Command to execute.";
-    };
-
-    script = mkOption {
-      default = "";
-      type = types.lines;
-      description = "Script to execute.";
-    };
-
-    privileged = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Run command as privileged.";
-    };
-
-    timeout = mkOption {
-      default = 30;
-      type = types.int;
-      description = "Command timeout.";
-    };
-  };
-
-  startOptions = commandOptions // {
-    processName = mkOption {
-      default = "";
-      type = types.str;
-      description = "Name of the process when running command.";
-    };
-  };
-
-  stopOptions = commandOptions // {
-    stopSignal = mkOption {
-      default = "TERM";
-      type = types.either types.str types.int;
-      description = "Signal to stop service.";
-    };
-
-    stopMode = mkOption {
-      default = "group";
-      type = types.enum ["process" "group" "mixed"];
-      description = "Specifies how processes shall be stopped.";
-    };
-  };
-
-  dataContainerOptions = { name, config, ... }: {
-    options = commonOptions // {
-
-      name = mkOption {
-        default = "";
-        type = types.str;
-        description = "Name of data container.";
-      };
-
-      type = mkOption {
-        default = "lib";
-        type = types.enum ["db" "lib" "log" "run" "spool"];
-        description = "Type of data container.";
-      };
-
-      mode = mkOption {
-        default = "600";
-        type = types.str;
-        description = "File mode for data container";
-      };
-
-      user = mkOption {
-        default = "";
-        type = types.str;
-        description = "Data container user.";
-      };
-
-      group = mkOption {
-        default = "";
-        type = types.str;
-        description = "Data container group.";
-      };
-
-    };
-
-    config = {
-      name = mkDefault name;
-    };
-
-  };
-
-  socketOptions = commonOptions // {
-    listen = mkOption {
-      type = types.str;
-      example = "0.0.0.0:993";
-      description = "Address or file where socket should listen.";
-    };
-
-    type = mkOption {
-      type = types.enum ["inet" "inet6" "unix"];
-      description = "Type of listening socket";
-    };
-
-    mode = mkOption {
-      default = "600";
-      type = types.str;
-      description = "File mode for socker";
-    };
-
-    user = mkOption {
-      default = "";
-      type = types.str;
-      description = "Socket owner user.";
-    };
-
-    group = mkOption {
-      default = "";
-      type = types.str;
-      description = "Socket owner group.";
-    };
-  };
-
-  serviceOptions =  { name, config, ... }: {
-    options = commonOptions // {
-      name = mkOption {
-        type = types.str;
-        description = ''
-          The name of the service.
-        '';
-      };
-
-      platforms = mkOption {
-        default = [];
-        type = types.listOf types.str;
-        description = ''
-          List of supported service platforms.
-        '';
-      };
-
-      type = mkOption {
-        default = "simple";
-        type = types.enum ["simple" "one-shot" "forking"];
-        description = "Type of serivce.";
-      };
-
-      environment = mkOption {
-        default = {};
-        type = types.attrsOf (types.either types.str types.package);
-        example = { PATH = "/foo/bar/bin"; LANG = "nl_NL.UTF-8"; };
-        description = "Environment variables passed to the service's processes.";
-      };
-
-      path = mkOption {
-        default = [];
-        description = ''
-          Packages added to the service's <envar>PATH</envar>
-          environment variable.  Both the <filename>bin</filename>
-          and <filename>sbin</filename> subdirectories of each
-          package are added.
-        '';
-      };
-
-      pidFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = ''
-          Service PID file path.
-        '';
-      };
-
-      user = mkOption {
-        default = "";
-        type = types.str;
-        description = "Run service under speciffic user.";
-      };
-
-      group = mkOption {
-        default = "";
-        type = types.str;
-        description = "Run service under speciffic group.";
-      };
-
-      start = mkOption {
-        default = {};
-        type = types.nullOr types.optionSet;
-        options = [ startOptions ];
-        description = "Command to start service";
-      };
-
-      stop = mkOption {
-        default = {};
-        type = types.nullOr types.optionSet;
-        options = [ stopOptions ];
-        description = "Command to stop service";
-      };
-
-      reload = mkOption {
-        default = null;
-        type = types.nullOr types.optionSet;
-        options = [ commandOptions ];
-        description = "Command to reload service";
-      };
-
-      preStart = mkOption {
-        default = null;
-        type = types.nullOr types.optionSet;
-        options = [ commandOptions ];
-        description = "Command to execute before service start.";
-      };
-
-      postStart = mkOption {
-        default = null;
-        type = types.nullOr types.optionSet;
-        options = [ commandOptions ];
-        description = "Command to execute after service start.";
-      };
-
-      postStop = mkOption {
-        default = null;
-        type = types.nullOr types.optionSet;
-        options = [ commandOptions ];
-        description = "Command to execute after service stop.";
-      };
-
-      workingDirectory = mkOption {
-        default = null;
-        type = types.nullOr types.path;
-        description = "Service working directory.";
-      };
-
-      restart = mkOption (let
-        restartConditions = ["success" "failure" "changed"];
-      in {
-        default = ["changed"];
-        apply = value:
-          if isList value then value else
-          if value == "allways" then restartConditions
-          else [value "changed"];
-        type = types.uniq (
-          types.either
-            (types.enum (restartConditions ++ ["allways"]))
-            (types.listOf (types.enum restartConditions))
-        );
-        description = ''
-          Conditions when to restart a service. If value is a list
-          it must contain one of "success", "failure" and "changed" values.
-          If value is a string, it must be one of "sucess", "failure" or
-          "allways". At the same time if value is a string "changed" condition
-          is allways applied.
-        '';
-      });
-
-      exitCodes = mkOption {
-        default = [0 1 2 15 13];
-        type = types.listOf types.int;
-        description = "List of exit codes.";
-      };
-
-      requires = {
-        services = mkOption {
-          default = [];
-          type = types.listOf types.str;
-          description = ''
-            List of service dependencies.
-          '';
-        };
-
-        sockets = mkOption {
-          default = [];
-          type = types.listOf types.str;
-          description = ''
-            List of socket names required by service.
-          '';
-        };
-
-        dataContainers = mkOption {
-          default = [];
-          type = types.listOf types.str;
-          description = ''
-            List of data container names required by service.
-          '';
-        };
-
-        ports = mkOption {
-          default = [];
-          type = types.listOf (types.either types.int types.attrs);
-          apply = ports: map (el:
-            if isInt el then {number = el; type = "tcp";} else el
-          ) ports;
-          example = [ 80 {number = 53; type = "udp";} ];
-          description = ''
-            List of free ports required by service.
-          '';
-        };
-
-        strictUsersAndGroups = mkOption {
-          default = false;
-          type = types.bool;
-          description = ''
-            Requires that service must run under speciffic user and group
-            speciffied with user and group parameter. This is for services where
-            user and group can't be changed.
-          '';
-        };
-
-        dropPrivileges = mkOption {
-          default = false;
-          type = types.bool;
-          description = ''
-            Whether service requires that it's phases are run with dropped
-            privileges. This is required by some services, which cannot run as
-            privileged(as root).
-          '';
-        };
-
-        networking = mkOption {
-          default = false;
-          type = types.bool;
-          description = ''
-            Whether service requires networking.
-          '';
-        };
-
-        displayManager = mkOption {
-          default = false;
-          type = types.bool;
-          description = ''
-            Whether service requires display manager.
-          '';
-        };
-      };
-    };
-
-    config = {
-      name = mkDefault name;
-    };
-  };
-}
diff --git a/services/services.nix b/services/services.nix
deleted file mode 100644
index bd0cf1bd4a28..000000000000
--- a/services/services.nix
+++ /dev/null
@@ -1,215 +0,0 @@
-{ config, options, lib, pkgs,  ... }:
-
-with lib;
-with import ./service-config.nix { inherit config lib; };
-
-let
-  pm = config.sal.processManager;
-
-  serviceConfig = { name, config, ... }: {
-    config = mkMerge [
-      {
-        path = [
-          pkgs.coreutils
-          pkgs.findutils
-          pkgs.gnugrep
-          pkgs.gnused
-        ] ++ pm.extraPath;
-      }
-    ];
-  };
-
-in {
-  options = {
-    sal.services = mkOption {
-      default = {};
-      type = types.attrsOf types.optionSet;
-      options = [ serviceOptions serviceConfig ];
-      description = "Definition of sal services.";
-    };
-
-    sal.sockets = mkOption {
-      default = {};
-      type = types.attrsOf types.optionSet;
-      options = [ socketOptions ];
-      description = "Definition of sal sockets.";
-    };
-
-    sal.dataContainers = mkOption {
-      default = {};
-      type = types.attrsOf types.optionSet;
-      options = [ dataContainerOptions ];
-      description = "Definition of sal data containers.";
-    };
-
-    sal.dataContainerPaths = mkOption {
-      default = [];
-      type = types.attrsOf types.path;
-      description = "Paths to data containers.";
-    };
-
-    sal.systemName = mkOption {
-      type = types.str;
-      description = "Name of the system sal is providing services for.";
-      example = "nixos";
-    };
-
-    sal.timeZone = mkOption {
-      default = "UTC";
-      type = types.str;
-      example = "America/New_York";
-      description = ''
-        The time zone used when displaying times and dates. See <link
-        xlink:href="https://en.wikipedia.org/wiki/List_of_tz_database_time_zones"/>
-        for a comprehensive list of possible values for this setting.
-      '';
-    };
-
-    sal.processManager.name = mkOption {
-      type = types.str;
-      description = "Name of the process manager.";
-    };
-
-    sal.processManager.supports = {
-      platforms = mkOption {
-        default = [ pkgs.lib.stdenv.system ];
-        type = types.listOf types.str;
-        description = "List of supported platforms by process manager.";
-      };
-
-      fork = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether process mananager supports processes that forks themselves.";
-      };
-
-      syslog = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether process manager has syslog.";
-      };
-
-      privileged = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether process manager is running with system privileges.";
-      };
-
-      users = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether process manager supports user creation.";
-      };
-
-      dropPrivileges = mkOption {
-        default = config.sal.processManager.supports.users;
-        type = types.bool;
-        description = "Whether process manager can drop privileges.";
-      };
-
-      socketTypes = mkOption {
-        default = [];
-        type = types.enum ["inet" "inet6" "unix"];
-        description = "List of supported socket types";
-      };
-
-      networkNamespaces = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether services run in separated network namespaces.";
-      };
-    };
-
-    sal.processManager.envNames = mkOption {
-      default = {};
-      apply = el: mapAttrs (n: v: {outPath = v; var = "\$" + v;}) el;
-      type = types.attrsOf types.str;
-      description = ''
-        Environment variable names. If you suffix argument with .var
-        you will get environment variable in it's variable form.
-      '';
-    };
-
-    sal.processManager.extraPath = mkOption {
-      default = [];
-      type = types.listOf types.package;
-      description = ''
-        Extra packages to be put in path.
-      '';
-    };
-
-    sal.processManager.enableDefaults = mkOption {
-      default = true;
-      type = types.bool;
-      description = ''
-        Whether to enable default services.
-      '';
-    };
-  };
-
-  config = {
-    sal.timeZone = mkAliasDefinitions (options.time.timeZone or {});
-
-    assertions =
-      # Check services
-      (flatten (mapAttrsToList (n: s:
-        [
-          # Check platforms
-          {
-            assertion =
-              any (p: contains p pm.supports.platforms) s.platforms;
-            message =
-              "Service ${n} is not supported on any of the platforms that ${pm.name} supports.";
-          }
-
-          # Check drop privileges
-          {
-            assertion =
-              !s.requires.dropPrivileges ||
-              (s.requires.dropPrivileges && pm.supports.dropPrivileges);
-            message =
-              "Service ${n} requires to drop privileges and ${pm.name} has no sane way to do that.";
-          }
-
-          # Check strict users and groups
-          {
-            assertion =
-              !s.requires.strictUsersAndGroups ||
-              (s.requires.strictUsersAndGroups && pm.supports.users);
-            message =
-              "Service ${n} requires strict users and groups and ${pm.name} has no users support.";
-          }
-        ] ++
-
-        # Check privileges
-        (
-          map (cmd: {
-            assertion =
-              s."${cmd}" == null ||
-              !s."${cmd}".privileged ||
-              (s."${cmd}".privileged && pm.supports.privileged);
-            message =
-              "Service ${n} command for ${cmd} can only start with systems privilges and ${pm.name} does not seem to have them";
-          })
-          ["start" "stop" "reload" "preStart" "postStart" "postStop"]
-        ) ++
-
-        # Check ports
-        (
-          map (port: mapAttrsToList (n2: s2: {
-            assertion =
-              !(contains port s2.requires.ports && !pm.supports.networkNamespaces);
-            message =
-              "Service ${n} ports clash with service ${n2} ports and ${pm.name} does not support network namespaces.";
-          }) (filterAttrs (n2: s2: s2 != s) config.sal.services)) s.requires.ports
-        )
-      ) config.sal.services)) ++
-
-      # Check sockets
-      (mapAttrsToList (n: v: [{
-        assertion = contains v.type pm.supports.socketTypes;
-        message = "Socket ${n} with type ${v.type} is not supported on ${pm.name}.";
-      }]) config.sal.sockets);
-
-  };
-}
