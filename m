From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release: add nixos/tests/switch-test.nix to tested job
Date: Sat, 18 Nov 2017 22:37:48 +0000
Message-ID: <31805.patch.f8fb6a679e06@nixpkgs.nixlore.dev>
In-Reply-To: <31805@nixpkgs.nixlore.dev>
References: <31805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31805/commits/f8fb6a679e060ae84e9e4ffdb7cb99c51d7f4003
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 1 +
 nixos/release.nix          | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 125e6b7050bc..e12da703f8d7 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -114,6 +114,7 @@ in rec {
         (all nixos.tests.sddm.default)
         (all nixos.tests.simple)
         (all nixos.tests.slim)
+        (all nixos.tests.switchTest)
         (all nixos.tests.udisks2)
         (all nixos.tests.xfce)
 
diff --git a/nixos/release.nix b/nixos/release.nix
index 28eb76d888e4..cad3f96828a1 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -327,6 +327,7 @@ in rec {
   tests.slim = callTest tests/slim.nix {};
   tests.smokeping = callTest tests/smokeping.nix {};
   tests.snapper = callTest tests/snapper.nix {};
+  tests.switchTest = callTest tests/switch-test.nix {};
   tests.taskserver = callTest tests/taskserver.nix {};
   tests.tomcat = callTest tests/tomcat.nix {};
   tests.udisks2 = callTest tests/udisks2.nix {};
