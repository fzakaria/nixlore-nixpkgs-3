From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos programs: clean-up "let ... in" abstractions
Date: Fri, 14 Aug 2015 12:40:07 +0000
Message-ID: <9250.patch.72ee7be3d340@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/72ee7be3d340d81444d989812e277527acb283c5
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/environment.nix | 10 ++--------
 nixos/modules/programs/shell.nix       |  6 ------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 401d152941a0..a1708c4db9e5 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -6,12 +6,6 @@
 
 with lib;
 
-let
-
-  cfg = config.environment;
-
-in
-
 {
 
   config = {
@@ -50,14 +44,14 @@ in
     environment.extraInit =
       ''
          unset ASPELL_CONF
-         for i in ${concatStringsSep " " (reverseList cfg.profiles)} ; do
+         for i in ${concatStringsSep " " (reverseList config.environment.profiles)} ; do
            if [ -d "$i/lib/aspell" ]; then
              export ASPELL_CONF="dict-dir $i/lib/aspell"
            fi
          done
 
          export NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/$USER"
-         export NIX_PROFILES="${concatStringsSep " " (reverseList cfg.profiles)}"
+         export NIX_PROFILES="${concatStringsSep " " (reverseList config.environment.profiles)}"
       '';
 
   };
diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
index d8845fd8f446..4a4a492bb3fc 100644
--- a/nixos/modules/programs/shell.nix
+++ b/nixos/modules/programs/shell.nix
@@ -4,12 +4,6 @@
 
 with lib;
 
-let
-
-  cfg = config.environment;
-
-in
-
 {
 
   config = {
