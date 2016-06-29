From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Switch to smarter multiline antiquotations
Date: Wed, 29 Jun 2016 13:14:21 +0000
Message-ID: <16598.patch.3c3aec5e44f9@nixpkgs.nixlore.dev>
In-Reply-To: <16598@nixpkgs.nixlore.dev>
References: <16598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16598/commits/3c3aec5e44f91454d60dc9463c34b5b95ccd8a69
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nix/pull/580.
---
 default.nix    | 8 ++++++--
 lib/minver.nix | 2 +-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/default.nix b/default.nix
index c384a5bb6946..1e2071c9d6ff 100644
--- a/default.nix
+++ b/default.nix
@@ -1,4 +1,8 @@
-let requiredVersion = import ./lib/minver.nix; in
+let
+  requiredVersion = import ./lib/minver.nix;
+  forcedAntiquotations = builtins ? forceSmartAntiquotations && builtins.forceSmartAntiquotations;
+
+in
 
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
 
@@ -6,4 +10,4 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
 
 else
 
-  import ./pkgs/top-level
+  builtins.deepSeq forcedAntiquotations (import ./pkgs/top-level)
diff --git a/lib/minver.nix b/lib/minver.nix
index 4f448266d06a..53c91d54c93b 100644
--- a/lib/minver.nix
+++ b/lib/minver.nix
@@ -1,2 +1,2 @@
 # Expose the minimum required version for evaluating Nixpkgs
-"1.10"
+"1.12"
