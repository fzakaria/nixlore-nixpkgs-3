From: "Thomas Kim Pham" <thomas.pham@ithings.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] azure waagent: 2.0 -> 2.2.36
Date: Wed, 06 Mar 2019 21:00:01 +0000
Message-ID: <56986.patch.a35ae369c7b1@nixpkgs.nixlore.dev>
In-Reply-To: <56986@nixpkgs.nixlore.dev>
References: <56986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56986/commits/a35ae369c7b1e5242581ac1cadea36d6de416ebc
X-GitHub-Login: thpham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/azure-agent-entropy.patch        |  8 +++++---
 nixos/modules/virtualisation/azure-agent.nix        | 13 ++++++++-----
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-agent-entropy.patch b/nixos/modules/virtualisation/azure-agent-entropy.patch
index 2a7ad08a4afc..7c8f4ec3c566 100644
--- a/nixos/modules/virtualisation/azure-agent-entropy.patch
+++ b/nixos/modules/virtualisation/azure-agent-entropy.patch
@@ -1,6 +1,8 @@
---- a/waagent	2016-03-12 09:58:15.728088851 +0200
-+++ a/waagent	2016-03-12 09:58:43.572680025 +0200
-@@ -6173,10 +6173,10 @@
+diff --git a/bin/waagent2.0 b/bin/waagent2.0
+index 25aa0ce..b561ba7 100644
+--- a/bin/waagent2.0
++++ b/bin/waagent2.0
+@@ -5678,10 +5678,10 @@ class Agent(Util):
              Log("MAC  address: " + ":".join(["%02X" % Ord(a) for a in mac]))
          
          # Consume Entropy in ACPI table provided by Hyper-V
diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index 770cefbcd511..efe8a2802118 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -7,12 +7,13 @@ let
   cfg = config.virtualisation.azure.agent;
 
   waagent = with pkgs; stdenv.mkDerivation rec {
-    name = "waagent-2.0";
+    name = "waagent-2.2";
+    version = "2.2.36";
     src = pkgs.fetchFromGitHub {
       owner = "Azure";
       repo = "WALinuxAgent";
-      rev = "1b3a8407a95344d9d12a2a377f64140975f1e8e4";
-      sha256 = "10byzvmpgrmr4d5mdn2kq04aapqb3sgr1admk13wjmy5cd6bwd2x";
+      rev = "v${version}";
+      sha256 = "09rv28rmvi26lf6gnk44bcgi3kij363p01x916c3asbawrmxxipd";
     };
 
     patches = [ ./azure-agent-entropy.patch ];
@@ -23,7 +24,7 @@ let
                     procps # for pidof
                     shadow # for useradd, usermod
                     utillinux # for (u)mount, fdisk, sfdisk, mkswap
-                    parted
+                    parted bash
                   ];
     pythonPath = [ pythonPackages.pyasn1 ];
 
@@ -31,13 +32,15 @@ let
     buildPhase = false;
 
     installPhase = ''
+      substituteInPlace config/66-azure-storage.rules \
+          --replace /bin/sh "${bash}/bin/sh"
       substituteInPlace config/99-azure-product-uuid.rules \
           --replace /bin/chmod "${coreutils}/bin/chmod"
       mkdir -p $out/lib/udev/rules.d
       cp config/*.rules $out/lib/udev/rules.d
 
       mkdir -p $out/bin
-      cp waagent $out/bin/
+      cp bin/waagent2.0 $out/bin/waagent
       chmod +x $out/bin/waagent
 
       wrapProgram "$out/bin/waagent" \
