From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/keystone: add test in release.nix
Date: Sun, 04 Dec 2016 21:56:52 +0000
Message-ID: <20905.patch.cdd4b0f07172@nixpkgs.nixlore.dev>
In-Reply-To: <20905@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905/commits/cdd4b0f07172f7669bcc4cfca718a7530055f621
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix        | 1 +
 nixos/tests/keystone.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index 4fd48bc2477f..819fd32db17b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -256,6 +256,7 @@ in rec {
   tests.kde5 = callTest tests/kde5.nix {};
   tests.keymap = callSubTests tests/keymap.nix {};
   tests.initrdNetwork = callTest tests/initrd-network.nix {};
+  tests.keystone = callTest tests/keystone.nix {};
   tests.kubernetes = hydraJob (import tests/kubernetes.nix { system = "x86_64-linux"; });
   tests.latestKernel.login = callTest tests/login.nix { latestKernel = true; };
   #tests.lightdm = callTest tests/lightdm.nix {};
diff --git a/nixos/tests/keystone.nix b/nixos/tests/keystone.nix
index 872d6c0784bf..358e352f776f 100644
--- a/nixos/tests/keystone.nix
+++ b/nixos/tests/keystone.nix
@@ -19,6 +19,9 @@ let
   demoOpenstackCmd = "OS_TENANT_NAME=demo OS_USERNAME=demo OS_PASSWORD=demo OS_AUTH_URL=http://localhost:5000/v3 OS_IDENTITY_API_VERSION=3 openstack";
 
 in makeTest {
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ lewo ];
+  };
   machine =
     { config, pkgs, ... }:
     {
