From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] reverted some platform changes
Date: Fri, 10 Nov 2017 02:23:21 +0000
Message-ID: <31463.patch.8a2a39f0ca2a@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/8a2a39f0ca2a29459926cd24766b352d113d566d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix       | 5 ++---
 pkgs/os-specific/linux/kernel/manual-config.nix | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index f0e7db77ae05..05672caf96d1 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -54,9 +54,8 @@ let
     features = kernelFeatures; # Ensure we know of all extra patches, etc.
   };
 
-  # CARE I modified the line below
-  config = configWithPlatform hostPlatform;
-  configCross = configWithPlatform hostPlatform;
+  config = configWithPlatform stdenv.platform;
+  configCross = configWithPlatform hostPlatform.platform;
 
     configDrv = callPackage ./config.nix {
     inherit ignoreConfigErrors;
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index ee037cfeeb04..3cbc554b5229 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -60,7 +60,7 @@ let
   inherit (stdenv.lib)
     hasAttr getAttr optional optionalString optionalAttrs maintainers platforms;
 
-  platform = hostPlatform;
+  platform = stdenv.platform;
 
   installkernel = writeTextFile { name = "installkernel"; executable=true; text = ''
     #!${stdenv.shell} -e
