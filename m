From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/installer: Fail on impure udev rules
Date: Wed, 03 Feb 2016 14:57:45 +0000
Message-ID: <12804.patch.9c13fe660435@nixpkgs.nixlore.dev>
In-Reply-To: <12804@nixpkgs.nixlore.dev>
References: <12804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12804/commits/9c13fe6604358e5255457422acbe8e03734f1e44
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 9f2a61c in place, let's actually use this in the installer tests to
make sure we won't shovel FHS paths down the throad of unstable channel
users.

I've tested this by running all of the installer tests for x86_64-linux
and they all succeeded.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/installer.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 84fdb027ed85..cbfdad8d76bb 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -30,6 +30,8 @@ let
 
         hardware.enableAllFirmware = lib.mkForce false;
 
+        services.udev.allowImpurePaths = false;
+
         ${replaceChars ["\n"] ["\n  "] extraConfig}
       }
     '';
@@ -185,6 +187,8 @@ let
 
             hardware.enableAllFirmware = mkForce false;
 
+            services.udev.allowImpurePaths = false;
+
             # The test cannot access the network, so any packages we
             # need must be included in the VM.
             system.extraDependencies =
