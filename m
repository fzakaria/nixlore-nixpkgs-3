From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/59] release.nix: blacklist some module tests
Date: Wed, 31 Aug 2016 05:14:49 +0000
Message-ID: <18142.patch.a812b6f37ad9@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/a812b6f37ad98dcda37e92e7e045152d9ff3c756
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blacklists the module tests that were not originally in release.nix.
---
 nixos/release.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index ae3b9bf663dc..2ccaddfc5dda 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -75,8 +75,19 @@ let
   }).config));
 
   # list of blacklisted module tests that shouldn't end in `tests.module`
-  # example: blacklistedModuleTests = [ "panamax" ];
-  blacklistedModuleTests = [ ];
+  blacklistedModuleTests = [
+    "postgis"
+    "emacs-daemon"
+    "gitlab"
+    "haka"
+    "lightdm"
+    "logstash"
+    "mesos"
+    "panamax"
+    "rabbitmq"
+    "riak"
+    "slurm"
+  ];
 
   # Gather tests declared in modules meta.tests
   # args is a set of { "testName" = { extra args }; } to override test arguments, typically systems
