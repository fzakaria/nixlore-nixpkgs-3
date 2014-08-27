From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add bitcoin service
Date: Wed, 27 Aug 2014 10:21:08 +0000
Message-ID: <3808.patch.973254495357@nixpkgs.nixlore.dev>
In-Reply-To: <3808@nixpkgs.nixlore.dev>
References: <3808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3808/commits/9732544953574073943966cd00d138cb75530ddd
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix              |   1 +
 nixos/modules/module-list.nix           |   1 +
 nixos/modules/services/misc/bitcoin.nix | 133 ++++++++++++++++++++++++
 3 files changed, 135 insertions(+)
 create mode 100644 nixos/modules/services/misc/bitcoin.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 99a33f68735c..34f29d7dcffb 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -147,6 +147,7 @@
       riemann = 137;
       riemanndash = 138;
       radvd = 139;
+      bitcoin = 140;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59c69f060b9a..7891aa92fbe1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -164,6 +164,7 @@
   ./services/misc/siproxd.nix
   ./services/misc/svnserve.nix
   ./services/misc/synergy.nix
+  ./services/misc/bitcoin.nix
   ./services/monitoring/apcupsd.nix
   ./services/monitoring/dd-agent.nix
   ./services/monitoring/graphite.nix
diff --git a/nixos/modules/services/misc/bitcoin.nix b/nixos/modules/services/misc/bitcoin.nix
new file mode 100644
index 000000000000..c3ce732ba8b0
--- /dev/null
+++ b/nixos/modules/services/misc/bitcoin.nix
@@ -0,0 +1,133 @@
+{ config, pkgs, ... }:
+
+with pkgs.lib;
+
+let
+
+  gcfg = config.services.bitcoin;
+
+  makeBitcoinWallet = cfg: name:
+    let
+      dataDir = "${gcfg.dataDir}/${name}";
+
+      configFile = pkgs.writeText "${name}.conf"
+        ''
+          datadir=${dataDir}
+          ${cfg.config}
+        '';
+
+    in {
+      description = "Bitcoin Wallet Instance For ‘${name}’";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-interfaces.target" ];
+
+      preStart = ''
+        mkdir -m 0700 -p ${dataDir}
+        if [ "$(id -u)" = 0 ]; then
+          chown -R ${gcfg.user} ${dataDir}
+        fi
+      '';
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/${cfg.package.walletName}d -conf=${configFile}";
+        PermissionsStartOnly = true;
+        User = gcfg.user;
+      };
+    };
+
+in {
+
+  ###### interface
+
+  options = {
+
+    services.bitcoin = {
+
+      user = mkOption {
+        default = "bitcoin";
+        description = "User account under which bitcoin related services run";
+        type = types.str;
+      };
+
+      dataDir = mkOption {
+        default = "/var/lib/wallets";
+        description = "Base data directory for wallets";
+        type = types.path;
+      };
+
+      wallets = mkOption {
+        default = {};
+
+        example = literalExample ''
+          {
+            bitcoin = {
+              config = '''
+                rpcuser=test
+                rpcpassword=dasdGfhoiu35BCV47586fgdh234GDFSEG
+                rpcport=7333
+              ''';
+              package = pkgs.bitcoinWallets.bitcoin;
+            };
+            litecoin = {
+              config = '''
+                rpcuser=liteuserx
+                rpcpassword=nkrt345udsdfjhgjhsdfuyrt78rtTJHRFHTDTYD
+                rpcport=9334
+                port=9335
+                gen=0
+              ''';
+              package = pkgs.bitcoinWallets.litecoin;
+            };
+          }
+        '';
+
+        description = ''
+          Each attribute of this option defines a systemd service that
+          runs a bitcoin wallet instance. The name of each systemd service is
+          <literal>bitcoin-<replaceable>name</replaceable>.service</literal>,
+          where <replaceable>name</replaceable> is the corresponding
+          attribute name.
+        '';
+
+        type = types.attrsOf types.optionSet;
+
+        options = {
+          config = mkOption {
+            description = "Configuration of bitcoin wallet instance.";
+            default = ''
+              rpcuser=bitcoin
+              rpcpassword=test
+            '';
+            type = types.lines;
+          };
+
+          package = mkOption {
+            description = "Which bitcoin wallet package to use";
+            default = pkgs.bitcoind;
+            type = types.package;
+          };
+        };
+      };
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf (gcfg.wallets != {}) {
+
+    users.extraUsers = optionalAttrs (gcfg.user == "bitcoin") (singleton
+      { name = "bitcoin";
+        uid = config.ids.uids.bitcoin;
+        description = "Bitcoin user";
+        home = gcfg.dataDir;
+      });
+
+    systemd.services = listToAttrs (mapAttrsFlatten (name: value: nameValuePair "${name}" (makeBitcoinWallet value name)) gcfg.wallets);
+
+  };
+
+}
