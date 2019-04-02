From: "Benjamin Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apache Flume Initial Module
Date: Tue, 02 Apr 2019 02:19:24 +0000
Message-ID: <58728.patch.d6b443fc396c@nixpkgs.nixlore.dev>
In-Reply-To: <58728@nixpkgs.nixlore.dev>
References: <58728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58728/commits/d6b443fc396cadc5c11103c13cbafc39f31b56a3
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                   |   1 +
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/misc/apache-flume.nix | 165 +++++++++++++++++++
 pkgs/servers/apache-flume/default.nix        |   8 +-
 4 files changed, 170 insertions(+), 5 deletions(-)
 create mode 100644 nixos/modules/services/misc/apache-flume.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 5b7fa5d2b98f..7b068070d855 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -340,6 +340,7 @@
       cockroachdb = 313;
       zoneminder = 314;
       paperless = 315;
+      apache-flume = 316;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bc8bcc0cd8f6..580073046a16 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -374,6 +374,7 @@
   ./services/mail/roundcube.nix
   ./services/mail/nullmailer.nix
   ./services/misc/airsonic.nix
+  ./services/misc/apache-flume.nix
   ./services/misc/apache-kafka.nix
   ./services/misc/autofs.nix
   ./services/misc/autorandr.nix
diff --git a/nixos/modules/services/misc/apache-flume.nix b/nixos/modules/services/misc/apache-flume.nix
new file mode 100644
index 000000000000..c8864dcf3925
--- /dev/null
+++ b/nixos/modules/services/misc/apache-flume.nix
@@ -0,0 +1,165 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.apache-flume;
+
+  flumeEnvSh = pkgs.writeTextDir "flume-env.sh" cfg.flumeEnvSh;
+  coreSiteXml = pkgs.writeTextDir "core-site.xml" cfg.coreSiteXml;
+  flumeConf = pkgs.writeText "flume.conf" cfg.flumeConf;
+  logConfig = pkgs.writeText "log4j.properties" cfg.log4jProperties;
+
+in {
+
+  options.services.apache-flume = {
+    enable = mkOption {
+      description = "Whether to enable Apache flume.";
+      default = false;
+      type = types.bool;
+    };
+
+    homeDir = mkOption {
+      description = "Home directory for the flume user.";
+      default = "/var/lib/apache-flume";
+      type = types.path;
+    };
+
+    flumeConf = mkOption {
+      description = "Complete flume.conf content.";
+      type = types.lines;
+      example = ''
+        a1.sources = r1
+        a1.sources.r1.type = netcat
+        a1.sources.r1.bind = localhost
+        a1.sources.r1.port = 44444
+      '';
+      default = ''
+        # example.conf: A single-node Flume configuration
+
+        # Name the components on this agent
+        a1.sources = r1
+        a1.sinks = k1
+        a1.channels = c1
+
+        # Describe/configure the source
+        a1.sources.r1.type = netcat
+        a1.sources.r1.bind = localhost
+        a1.sources.r1.port = 44444
+
+        # Describe the sink
+        a1.sinks.k1.type = logger
+
+        # Use a channel which buffers events in memory
+        a1.channels.c1.type = memory
+        a1.channels.c1.capacity = 1000
+        a1.channels.c1.transactionCapacity = 100
+
+        # Bind the source and sink to the channel
+        a1.sources.r1.channels = c1
+        a1.sinks.k1.channel = c1
+      '';
+    };
+
+    hadoopPackage = mkOption {
+      description = "Which hadoop package to use for Flume.";
+      default = pkgs.hadoop;
+      defaultText = "pkgs.hadoop";
+      type = types.package;
+    };
+
+    log4jProperties = mkOption {
+      description = "Flume log4j property configuration.";
+      default = ''
+        log4j.rootLogger=INFO, stdout
+        log4j.appender.stdout=org.apache.log4j.ConsoleAppender
+        log4j.appender.stdout.layout=org.apache.log4j.PatternLayout
+        log4j.appender.stdout.layout.ConversionPattern=[%d] %p %m (%c)%n
+      '';
+      type = types.lines;
+    };
+
+    coreSiteXml = mkOption {
+      description = ''
+        core-site.xml for Hadoop properties.
+      '';
+      default = ''
+        <?xml-stylesheet type="text/xsl" href="configuration.xsl"?>
+        <configuration>
+          <property>
+             <name>fs.s3a.maxRetries</name>
+             <value>20</value>
+          </property>
+        </configuration>
+      '';
+      defaultText = "";
+      type = types.lines;
+      example = ''
+        <?xml-stylesheet type="text/xsl" href="configuration.xsl"?>
+        <configuration>
+          <property>
+             <name>fs.s3a.maxRetries</name>
+             <value>20</value>
+          </property>
+        </configuration>
+      '';
+    };
+
+    flumeEnvSh = mkOption {
+      description = ''
+        Flume environment config. This is sourced by flume on startup to
+        set certain environment variables.
+      '';
+      default = ''
+        export FLUME_JAVA_LIBRARY_PATH="${cfg.hadoopPackage}/lib/native"
+        export FLUME_JAVA_OPTS="-Dlog4j.configuration=file:${logConfig}"
+      '';
+      defaultText = "";
+      type = types.lines;
+      example = ''
+        export FLUME_CLASSPATH=/path/to/other/jars
+      '';
+    };
+
+    javaOptions = mkOption {
+      description = "Extra command line options for the JVM running flume.";
+      default = ''JAVA_OPTS="-Xmx20m"'';
+      type = types.str;
+      example = ''JAVA_OPTS="-Xmx20m"'';
+    };
+
+    package = mkOption {
+      description = "The flume package to use";
+      default = pkgs.apacheFlume;
+      defaultText = "pkgs.apacheFlume";
+      type = types.package;
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [cfg.package];
+
+    users.users = singleton {
+      name = "apache-flume";
+      uid = config.ids.uids.apache-flume;
+      description = "Apache flume daemon user";
+      home = cfg.homeDir;
+    };
+
+    systemd.services.apache-flume = {
+      description = "Apache flume Daemon";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        ExecStart = ''
+          ${cfg.package}/bin/flume-ng agent --classpath ${coreSiteXml} --conf ${flumeEnvSh} --conf-file ${flumeConf} --name agent
+        '';
+        User = "apache-flume";
+        SuccessExitStatus = "0 143";
+      };
+    };
+
+  };
+}
diff --git a/pkgs/servers/apache-flume/default.nix b/pkgs/servers/apache-flume/default.nix
index 75d9d93d76b9..c918884212aa 100644
--- a/pkgs/servers/apache-flume/default.nix
+++ b/pkgs/servers/apache-flume/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, jre, makeWrapper, hadoop, majorVersion ? "1.9.0" }:
+{ stdenv, fetchurl, jre, makeWrapper, majorVersion ? "1.9.0" }:
 
 let
   versionMap = {
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  buildInputs = [ hadoop jre makeWrapper ];
+  buildInputs = [ jre makeWrapper ];
 
   installPhase = ''
     mkdir -p $out
@@ -28,11 +28,9 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/bin
     cp bin/flume-ng $out/bin
-
     wrapProgram $out/bin/flume-ng \
-      --set JAVA_HOME "${jre}" \
       --set FLUME_HOME "$out" \
-      --set FLUME_JAVA_LIBRARY_PATH "${hadoop}/lib/native"
+      --set JAVA_HOME "${jre}"
     chmod +x $out/bin\/*
   '';
 
