From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] nixos/tests/lix: add failing test
Date: Fri, 01 Jan 2027 09:52:54 +0000
Message-ID: <610097.patch.228b2c48c875@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/228b2c48c8756f05cdacfa2cb80ca3fac85c94d1
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 543bcc83fdb7deff195cd683ea3213a30cde3787)
---
 nixos/tests/lix.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/tests/lix.nix b/nixos/tests/lix.nix
index 3cc46d9c7778..6277dff30b5b 100644
--- a/nixos/tests/lix.nix
+++ b/nixos/tests/lix.nix
@@ -22,6 +22,21 @@
       nix.package = lib.mkForce pkgs.lixPackageSets.lix_2_96.lix;
     };
   };
+
+  nodes.build-machines = { pkgs, ... }: {
+    nix.enable = true;
+
+    nix.package = pkgs.lix;
+
+    lix.buildMachines.machines.simple = {
+      enable = true;
+      jobs = 1;
+      uri = "ssh-ng://0.0.0.0:2922";
+      system-types = [ "x86_64-linux" ];
+      ssh-public-host-key = "ssh-ed25519 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+    };
+  };
+
   testScript = ''
     start_all()
     machine.wait_for_unit("sockets.target")
