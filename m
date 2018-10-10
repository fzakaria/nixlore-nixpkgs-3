From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] guacamole: init at 0.9.14
Date: Wed, 10 Oct 2018 03:06:45 +0000
Message-ID: <48140.patch.0743de9ecb0d@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140/commits/0743de9ecb0d176209765f60416772cbe7fba490
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/guacamole.nix | 138 ++++++++++++++++++
 pkgs/servers/guacamole/default.nix            |  38 +++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 179 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/guacamole.nix
 create mode 100644 pkgs/servers/guacamole/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index af630178a919..6efe9ee9874b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -689,6 +689,7 @@
   ./services/web-apps/atlassian/jira.nix
   ./services/web-apps/codimd.nix
   ./services/web-apps/frab.nix
+  ./services/web-apps/guacamole.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/nextcloud.nix
   ./services/web-apps/nexus.nix
diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
new file mode 100644
index 000000000000..c9c9cb20be22
--- /dev/null
+++ b/nixos/modules/services/web-apps/guacamole.nix
@@ -0,0 +1,138 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.guacamole;
+  uid = 54201;
+  gid = 54201;
+
+  guacamole_version = "0.9.14";
+  guacamole-client = pkgs.fetchurl {
+    url = "mirror://sourceforge/guacamole/guacamole-${guacamole_version}.war";
+    sha256 = "0kfr4g5nw0hl2wbxycvvy3h3avqk2k0q7xh0vlclk63a19rdjcc8";
+  };
+  guacamole-server = pkgs.guacamole;
+  guacamole_auth = builtins.fetchTarball {
+    url = "http://apache.org/dyn/closer.cgi?action=download&filename=guacamole/${guacamole_version}/binary/guacamole-auth-jdbc-${guacamole_version}.tar.gz";
+    sha256 = "1n6fnzc3jc5r1a4bdbl5nc5h6178kaix7rvqdr1jpfb5i3rd2sb4";
+  };
+  guacamole_path_suffix = removeSuffix ".war" (removePrefix "/nix/store/" guacamole-client);
+  guac_path = "${config.services.tomcat.baseDir}/webapps/guac";
+in
+
+{
+  options = {
+    services.guacamole = {
+      enable = mkOption {
+        description = "Enable guacamole";
+        default = false;
+        type = types.bool;
+      };
+      user = mkOption {
+        description = "User account under which guacd runs.";
+        default = "guacamole";
+        type = types.str;
+      };
+      group = mkOption {
+        description = "Group account under which guacd runs.";
+        default = "guacamole";
+        type = types.str;
+      };
+      # TODO: allow this to be refered to by file and avoid the store
+      guacamole_properties = mkOption {
+        description = "guacamole.properties in the docs";
+        default = ''
+          guacd-hostname: localhost
+          guacd-port: 4822
+          enable-websocket: true
+          postgresql-hostname: localhost
+          postgresql-port: 5432
+          postgresql-database: guacamole_db
+          postgresql-username: guacamole_user
+          postgresql-password: changeme
+          postgresql-default-max-connections: 1
+          postgresql-default-max-group-connections: 1
+        '';
+        type = types.str;
+      };
+      # TODO: allow this to be refered to by file and avoid the store
+      user_mapping = mkOption {
+        description = "user-mapping.xml in the docs";
+        default = ''
+<user-mapping>
+    <authorize username="user"
+        password="pppppppppppppppppppppppppppppp"
+        encoding="md5">
+	    <connection name="example.com">
+            <protocol>ssh</protocol>
+            <param name="username">user</param>
+            <param name="hostname">localhost</param>
+            <param name="port">22</param>
+        </connection>
+        <connection name="another">
+            <protocol>rdp</protocol>
+            <param name="security">any</param>
+            <param name="username">user</param>
+            <param name="hostname">somewhere</param>
+            <param name="port">3389</param>
+        </connection>
+    </authorize>
+</user-mapping>
+        '';
+        type = types.str;
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.guacd = 
+      let
+        user-mapping = builtins.toFile "user_mapping.xml" cfg.user_mapping;
+        guacamole-properties = builtins.toFile "guacamole.properties" cfg.guacamole_properties;
+
+      in {
+      description = "Guacamole Proxy Daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        PermissionsStartOnly = true;
+        # Someone with better tomcat experience needs to clean this up.
+        ExecStartPre = pkgs.writeScript "guacd-prestart.sh" ''
+            #!/bin/sh
+            set -x
+            ln -snfL ./${guacamole_path_suffix} ${guac_path}
+            ln -snfL ${user-mapping} ${guac_path}/user-mapping.xml
+            ln -snfL ${guacamole-properties} ${guac_path}/guacamole.properties
+            mkdir -p ${guac_path}/extensions
+            ln -snfL ${guacamole_auth}/postgresql/guacamole-auth-jdbc-postgresql-${guacamole_version}.jar ${guac_path}/extensions/guacamole-auth-jdbc-postgresql-${guacamole_version}.jar
+            chown ${config.services.tomcat.user}.${config.services.tomcat.group} ${guac_path} -R
+        '';
+        ExecStart = "${guacamole-server}/bin/guacd -f -L debug";
+        Restart = "on-failure";
+        User = cfg.user;
+        Group = cfg.group;
+      };
+    };
+
+    services.tomcat = {
+      enable = true;
+      webapps = [ guacamole-client ];
+      commonLibs = [ "${pkgs.postgresql_jdbc}/share/java/postgresql-jdbc.jar" ];
+    };
+    systemd.services.tomcat.serviceConfig.Environment = ["GUACAMOLE_HOME=${guac_path}" ];
+
+    users.users = optionalAttrs (cfg.user == "guacamole") (singleton {
+      name = cfg.user;
+      group = cfg.group;
+      uid = uid;
+    });
+
+    users.groups = optionalAttrs (cfg.group == "guacamole") (singleton {
+      name = cfg.group;
+      gid = gid;
+    });
+  };
+}
diff --git a/pkgs/servers/guacamole/default.nix b/pkgs/servers/guacamole/default.nix
new file mode 100644
index 000000000000..0d74e6696727
--- /dev/null
+++ b/pkgs/servers/guacamole/default.nix
@@ -0,0 +1,38 @@
+{stdenv, fetchFromGitHub, autoreconfHook, cairo, libjpeg_turbo, libpng, libossp_uuid
+,freerdp_legacy ,freerdp ,freerdpUnstable, pango, libssh2, libvncserver, libpulseaudio ,openssl, libvorbis, libwebp, pkgconfig, perl, libtelnet, inetutils,
+makeWrapper}:
+
+stdenv.mkDerivation rec {
+  name = "guacamole-${version}";
+  version = "0.9.14";
+
+  src = fetchFromGitHub {
+      owner = "apache";
+      repo = "incubator-guacamole-server";
+      rev = "7c191d7be0441a1cb64c90ab62d6535f3798eacb";
+      sha256 = "105zrav6igvj0cvc8208bgp9jffc1w4mvmn3h7mkx6pgam50hnvs";
+  };
+  NIX_CFLAGS_COMPILE= [
+    "-Wno-error=format-truncation"
+    "-Wno-error=format-overflow"
+  ];
+  buildInputs = with stdenv; [ freerdp_legacy freerdp freerdpUnstable autoreconfHook pkgconfig cairo libpng libjpeg_turbo libossp_uuid pango libssh2 libvncserver libpulseaudio openssl libvorbis libwebp libtelnet perl makeWrapper];
+
+  propogatedBuildInputs = with stdenv; [ freerdp_legacy freerdp autoreconfHook pkgconfig cairo libpng libjpeg_turbo libossp_uuid freerdp pango libssh2 libvncserver libpulseaudio openssl libvorbis libwebp inetutils];
+
+  patchPhase = ''
+    substituteInPlace ./src/protocols/rdp/keymaps/generate.pl --replace /usr/bin/perl "${perl}/bin/perl"
+    substituteInPlace ./src/protocols/rdp/Makefile.am --replace "-Werror -Wall" "-Wall"
+  '';
+  postInstall = ''
+    wrapProgram $out/sbin/guacd --prefix LD_LIBRARY_PATH ":" $out/lib
+    '';
+
+  meta = with stdenv.lib; {
+    description = "Clientless remote desktop gateway";
+    homepage = "https://guacamole.incubator.apache.org/";
+    maintainers = [ stdenv.lib.maintainers.tomberek ];
+    license = licenses.asl20;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e808b70fb41e..f1a019c94a88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13135,6 +13135,8 @@ with pkgs;
 
   gofish = callPackage ../servers/gopher/gofish { };
 
+  guacamole = callPackage ../servers/guacamole { pango = gnome2.pango; };
+
   grafana = callPackage ../servers/monitoring/grafana { };
 
   h2o = callPackage ../servers/http/h2o { };
