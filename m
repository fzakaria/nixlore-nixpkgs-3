From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] nix-rust
Date: Wed, 02 Aug 2017 15:54:04 +0000
Message-ID: <27875.patch.65009f2c2b64@nixpkgs.nixlore.dev>
In-Reply-To: <27875@nixpkgs.nixlore.dev>
References: <27875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27875/commits/65009f2c2b64f5c3d60ae2952546f68e06681322
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 12 +++++++++++-
 pkgs/top-level/rust-packages.nix               |  6 ++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index bebf4e145ca8..ea40a21e1e74 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -128,6 +128,16 @@ in
         '';
       };
 
+      openInFirewall = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Specifies whether the ports the SSH daemon listens on must
+          be enabled in the firewall. If set to false, at least some
+          of them must be open using the firewall module.
+        '';
+      };
+
       listenAddresses = mkOption {
         type = with types; listOf (submodule {
           options = {
@@ -299,7 +309,7 @@ in
 
       };
 
-    networking.firewall.allowedTCPPorts = cfg.ports;
+    networking.firewall.allowedTCPPorts = if cfg.openInFirewall then cfg.ports else [];
 
     security.pam.services.sshd =
       { startSession = true;
diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 7f866f69660c..54fc180fe2a5 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,9 +7,15 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
+<<<<<<< HEAD
   version = "2017-04-13";
   rev = "5758a926a647716bd650978ad53aeb4a0c5f9b45";
   sha256 = "1fnwh62k8fbflciv1qg3r9fsqn1xy72flyv15ii3mpja2vqzkdi2";
+=======
+  version = "2017-02-13";
+  rev = "1e63b42f967d6bb3338526c3570bf81049153702";
+  sha256 = "17w79fic6ndb724z7zywm1cisha362bjvs8sbvv740nrvsya41gy";
+>>>>>>> d30cd1bce4e54a95bb7d04bb1850e272d3424520
 
   src = fetchFromGitHub {
       inherit rev;
