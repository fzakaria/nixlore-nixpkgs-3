From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] StevenBlack-hosts: init at 2.5.52
Date: Fri, 14 Feb 2020 13:11:17 +0000
Message-ID: <80113.patch.46c090373f4e@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/46c090373f4eb8a605df77ca33b427c0299cefa9
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/StevenBlack-hosts.nix | 44 +++++++++++++++++++
 .../networking/StevenBlack-hosts/default.nix  | 43 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/networking/StevenBlack-hosts.nix
 create mode 100644 pkgs/applications/networking/StevenBlack-hosts/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f7e4ee6cd1ed..bf0d0f0dab26 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -714,6 +714,7 @@
   ./services/networking/sslh.nix
   ./services/networking/ssh/lshd.nix
   ./services/networking/ssh/sshd.nix
+  ./services/networking/StevenBlack-hosts.nix
   ./services/networking/strongswan.nix
   ./services/networking/strongswan-swanctl/module.nix
   ./services/networking/stunnel.nix
diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
new file mode 100644
index 000000000000..540b8bddac19
--- /dev/null
+++ b/nixos/modules/services/networking/StevenBlack-hosts.nix
@@ -0,0 +1,44 @@
+{config, lib, pkgs, ...}:
+with lib;
+{
+  options.services.stevenBlackHost = {
+    enable = mkEnableOption "filtering hosts via StevenBlack's hosts file";
+    flags = mkOption {
+      description = ''
+        Flags to passs while building the hosts file.
+        Note that compress and skipstatichosts are passed by default.
+        See also <link xlink:href="https://github.com/StevenBlack/hosts#command-line-options>here</link> for details.
+        Note that options thet modify directly the hosts file or he global DNS cache will error out as the hosts file is first built in the standard nix sandbox.
+      '';
+      default = {};
+      #TODO: cli setting type
+      type = with types; attrsOf (
+        oneOf [bool str (listOf bool) (listOf str)]
+      );
+      
+    };
+    whitelist = mkOption {
+      description = " List of hosts to allow";
+      default = "";
+      type = types.lines;
+
+    };
+  };
+  
+  config =
+    let
+      cfg = config.services.stevenBlackHost;
+    in mkIf cfg.enable {
+      
+      services.stevenBlackHost.flags={
+        compress = mkDefault true;
+        skipstatichosts = mkDefault true;
+      };
+      
+      networking.extraHosts = 
+        builtins.readFile (pkgs.StevenBlack-hosts.override{
+          inherit (cfg) flags whitelist;
+        })
+      ;
+    };
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
new file mode 100644
index 000000000000..f1de46f20946
--- /dev/null
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -0,0 +1,43 @@
+{ stdenvNoCC, fetchFromGitHub, python3, lib
+, flags ? {} ,whitelist ? ""}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "StevenBlack-hosts";
+  version = "2.5.52";
+  src = fetchFromGitHub {
+    owner = "StevenBlack";
+    repo = "hosts";
+    rev = version;
+    sha256 ="zQMzXci1/21PCvi8AGqyDataQl/kQJJ+jszxXd2XMQc=";
+  };
+
+  inherit whitelist;
+  passAsFile = ["whitelist"];
+  buildPhase =
+    let 
+      py = python3.withPackages (ps: with ps;[
+        lxml beautifulsoup4
+      ]);
+    in ''
+      ln -s $whitelistPath whitelist
+      ${py}/bin/python updateHostsFile.py \
+        ${lib.cli.toGNUCommandLineShell 
+          {} (flags // {
+            auto = true;
+            noupdate = true;
+            out = ".";
+          })
+        }
+    '';
+  
+  installPhase = ''
+    cp hosts $out
+  '';
+  
+  meta = with lib;{
+    homepage = "https://github.com/StevenBlack/hosts";
+    description = "Extending and consolidating hosts files from several well-curated sources";
+    license = licenses.unfreeRedistributable;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efd7e0da75eb..1f95b2556c71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6469,6 +6469,8 @@ in
     tex = texlive.combined.scheme-small;
   };
 
+  StevenBlack-hosts = callPackage ../applications/networking/StevenBlack-hosts {};
+
   sleuthkit = callPackage ../tools/system/sleuthkit {};
 
   sleepyhead = callPackage ../applications/misc/sleepyhead {};
