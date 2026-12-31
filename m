From: "Tim Zechmeister" <tim.zechmeister03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gokapi: set WorkingDirectory to %S/gokapi
Date: Thu, 31 Dec 2026 00:03:32 +0000
Message-ID: <609624.patch.d093a253f3d6@nixpkgs.nixlore.dev>
In-Reply-To: <609624@nixpkgs.nixlore.dev>
References: <609624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609624/commits/d093a253f3d637cd92d33045cd2399548b67cc7a
X-GitHub-Login: zimtechmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under DynamicUser = true (ProtectSystem=strict), the default working directory '/' is read-only. During initial /setup, Gokapi defaults its SQLite database path to './data/gokapi.sqlite', which fails with 'mkdir data: read-only file system'.

Setting WorkingDirectory = "%S/gokapi" ensures relative paths resolve inside the writable StateDirectory (/var/lib/gokapi), matching GOKAPI_CONFIG_DIR (%S/gokapi/config) and GOKAPI_DATA_DIR (%S/gokapi/data).

Assisted-by: Antigravity (Gemini 4 Neon)
---
 nixos/modules/services/networking/gokapi.nix | 1 +
 nixos/tests/gokapi.nix                       | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/gokapi.nix b/nixos/modules/services/networking/gokapi.nix
index 9ff12df5c036..5ea9bb556071 100644
--- a/nixos/modules/services/networking/gokapi.nix
+++ b/nixos/modules/services/networking/gokapi.nix
@@ -133,6 +133,7 @@ in
         PrivateTmp = true;
         StateDirectory = "gokapi";
         CacheDirectory = "gokapi";
+        WorkingDirectory = "%S/gokapi";
         Restart = "on-failure";
       };
     };
diff --git a/nixos/tests/gokapi.nix b/nixos/tests/gokapi.nix
index 585424f6b9f3..1b5d9cb61390 100644
--- a/nixos/tests/gokapi.nix
+++ b/nixos/tests/gokapi.nix
@@ -18,5 +18,8 @@ in
     machine.wait_for_unit("gokapi.service")
     machine.wait_for_open_port(${toString port})
     machine.succeed("curl --fail http://localhost:${toString port}/")
+    machine.succeed(
+        'test "$(readlink /proc/$(systemctl show -p MainPID --value gokapi.service)/cwd)" = "$(readlink -f /var/lib/gokapi)"'
+    )
   '';
 }
