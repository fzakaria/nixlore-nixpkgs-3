From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] passopolis: init at b827b3a6176e050deb729009676fad7e86e5393a
Date: Fri, 19 May 2017 03:09:46 +0000
Message-ID: <25907.patch.24d687171c8f@nixpkgs.nixlore.dev>
In-Reply-To: <25907@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907/commits/24d687171c8f7a68806be3aa22e0993d0a5c7f4f
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        |  1 +
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/misc/passopolis.nix | 83 ++++++++++++++++++++++
 pkgs/servers/passopolis/default.nix        | 24 +++++++
 pkgs/top-level/all-packages.nix            |  2 +
 5 files changed, 111 insertions(+)
 create mode 100644 nixos/modules/services/misc/passopolis.nix
 create mode 100644 pkgs/servers/passopolis/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index a3e397f2173b..9f24cff8a2d4 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -139,6 +139,7 @@
   dfoxfranke = "Daniel Fox Franke <dfoxfranke@gmail.com>";
   dgonyeo = "Derek Gonyeo <derek@gonyeo.com>";
   dipinhora = "Dipin Hora <dipinhora+github@gmail.com>";
+  disassembler = "Samuel Leathers <disasm@gmail.com";
   dmalikov = "Dmitry Malikov <malikov.d.y@gmail.com>";
   DmitryTsygankov = "Dmitry Tsygankov <dmitry.tsygankov@gmail.com>";
   dmjio = "David Johnson <djohnson.m@gmail.com>";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a358344a8880..9684a4313c54 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -306,6 +306,7 @@
   ./services/misc/octoprint.nix
   ./services/misc/packagekit.nix
   ./services/misc/parsoid.nix
+  ./services/misc/passopolis.nix
   ./services/misc/phd.nix
   ./services/misc/plex.nix
   ./services/misc/radarr.nix
diff --git a/nixos/modules/services/misc/passopolis.nix b/nixos/modules/services/misc/passopolis.nix
new file mode 100644
index 000000000000..bc3770d3e32d
--- /dev/null
+++ b/nixos/modules/services/misc/passopolis.nix
@@ -0,0 +1,83 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.passopolis;
+in {
+  ###### interface
+
+  options = {
+
+    services.passopolis = {
+
+      enable = mkEnableOption "Passopolis";
+
+      user = mkOption {
+        type = types.str;
+        default = "passopolis";
+        description = "User account under which passopolis runs.";
+      };
+
+      statePath = mkOption {
+        type = types.str;
+        default = "/var/passopolis";
+        description = "The state directory";
+      };
+
+      databaseHost = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = "Database hostname";
+      };
+
+      databaseName = mkOption {
+        type = types.str;
+        default = "passopolis";
+        description = "Database name";
+      };
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    users.extraUsers.passopolis =
+    {
+      name = cfg.user;
+      description = "Passopolis service user";
+    };
+
+    systemd.services.passopolis =
+    {
+      description = "Passopolis service";
+      after = [ "network.target" "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+      path = with pkgs; [
+        config.services.postgresql.package
+      ];
+      preStart = ''
+      mkdir -p ${cfg.statePath}
+      chown ${cfg.user} ${cfg.statePath}
+      if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
+        if ! test -e "${cfg.statePath}/db-created"; then
+          psql postgres -c "CREATE ROLE ${cfg.user} WITH LOGIN NOCREATEDB NOCREATEROLE NOCREATEUSER"
+          ${config.services.postgresql.package}/bin/createdb --owner ${cfg.user} ${cfg.databaseName} || true
+          touch "${cfg.statePath}/db-created"
+        fi
+      fi
+      '';
+
+      serviceConfig = {
+        PermissionsStartOnly = true; # preStart must be run as root
+        Type = "simple";
+        ExecStart = "${pkgs.jre}/bin/java -DgenerateSecretsForTest=true -Ddatabase_url=jdbc:postgresql://${cfg.databaseHost}:5432/${cfg.databaseName} -ea -jar ${pkgs.passopolis}/share/java/mitrocore.jar";
+        User = cfg.user;
+      };
+    };
+  };
+}
diff --git a/pkgs/servers/passopolis/default.nix b/pkgs/servers/passopolis/default.nix
new file mode 100644
index 000000000000..248cc8f799c2
--- /dev/null
+++ b/pkgs/servers/passopolis/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, antBuild, fetchgit, git, python }:
+
+let
+  version = "unstable-2016-05-07";
+in antBuild {
+  name = "passopolis-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/WeAreWizards/passopolis-server";
+    sha256 = "0ywmymbjcfsxv1p1j0l0lw9cb7f79h23ic1c4b5w5nb0k9f4zvfq";
+    rev = "b827b3a6176e050deb729009676fad7e86e5393a";
+    leaveDotGit = true;
+  };
+
+  buildInputs = [ git python ];
+  antTargets = [ "jar" ];
+
+  meta = {
+    homepage = "https://github.com/WeAreWizards/passopolis-server";
+    description = "A well-designed, well-functioning and secure secret manager.";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ disassembler ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16b52fa6f675..d1e41a72a1c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11034,6 +11034,8 @@ with pkgs;
 
   p910nd = callPackage ../servers/p910nd { };
 
+  passopolis = callPackage ../servers/passopolis { antBuild = releaseTools.antBuild; };
+
   petidomo = callPackage ../servers/mail/petidomo { };
 
   popa3d = callPackage ../servers/mail/popa3d { };
