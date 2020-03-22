From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/caddy2-etag: init
Date: Sun, 22 Mar 2020 00:37:58 +0000
Message-ID: <83111.patch.02b5dbc22b00@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111/commits/02b5dbc22b00739d41ae1de959db7e468eaf21e3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  1 +
 nixos/tests/caddy2-etag.nix | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 nixos/tests/caddy2-etag.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 581209873643..9baba4f3f7c0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -39,6 +39,7 @@ in
   borgbackup = handleTest ./borgbackup.nix {};
   buildbot = handleTest ./buildbot.nix {};
   caddy = handleTest ./caddy.nix {};
+  caddy2-etag = handleTest ./caddy2-etag.nix {};
   cadvisor = handleTestOn ["x86_64-linux"] ./cadvisor.nix {};
   cage = handleTest ./cage.nix {};
   cassandra = handleTest ./cassandra.nix {};
diff --git a/nixos/tests/caddy2-etag.nix b/nixos/tests/caddy2-etag.nix
new file mode 100644
index 000000000000..ff9181c43f65
--- /dev/null
+++ b/nixos/tests/caddy2-etag.nix
@@ -0,0 +1,12 @@
+import ./common/etag {
+  name = "caddy2-etag";
+
+  serverConfig = { config, pkgs, ... }: {
+    systemd.services.caddy2 = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.caddy2}/bin/caddy file-server -listen :80 -root ${config.test-support.etag.root}";
+      };
+    };
+  };
+}
