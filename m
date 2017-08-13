From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Nixpkgs config: NIXPKGS_CONFIG -> <nixpkgs-config>
Date: Sun, 13 Aug 2017 16:14:49 +0000
Message-ID: <28240.patch.de4bc7c566b2@nixpkgs.nixlore.dev>
In-Reply-To: <28240@nixpkgs.nixlore.dev>
References: <28240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28240/commits/de4bc7c566b2c933132db23be268de8a5be5fb59
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/configuration.xml                      | 9 ++++++---
 maintainers/scripts/test-eval-release.sh   | 2 +-
 nixos/modules/programs/environment.nix     | 3 +--
 nixos/modules/services/misc/nix-daemon.nix | 1 +
 pkgs/top-level/impure.nix                  | 4 ++--
 5 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index d129d8456a36..a42ce82b024a 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -48,10 +48,13 @@ configuration.</para>
   </listitem>
 
   <listitem>
-    <para>Otherwise, if the environment variable <varname>NIXPKGS_CONFIG</varname> is set and the path
-    exists, then it is imported and used as the nixpkgs configuration.</para>
+    <para>Otherwise, if the Nix path entry <literal>&lt;nixpkgs-config></literal> exists, 
+    then it is imported and used as the nixpkgs configuration.</para>
 
-    <para>On a NixOS system <varname>NIXPKGS_CONFIG</varname> is set to <filename>/etc/nix/nixpkgs-config.nix</filename>.
+    <para>See the section on <literal>NIX_PATH</literal> in the Nix manual for more details on how to 
+    set a value for <literal>&lt;nixpkgs-config></literal>.</para>
+
+    <para>On a NixOS system <literal>&lt;nixpkgs-config></literal> is set to <filename>/etc/nix/nixpkgs-config.nix</filename>.
     This can be used to set a global nixpkgs configuration for all users of that system.</para>
   </listitem>
 
diff --git a/maintainers/scripts/test-eval-release.sh b/maintainers/scripts/test-eval-release.sh
index 9ef531319e4d..8e5f1fca8dc9 100755
--- a/maintainers/scripts/test-eval-release.sh
+++ b/maintainers/scripts/test-eval-release.sh
@@ -3,5 +3,5 @@
 if [[ -z "$VERBOSE" ]]; then
   echo "You may set VERBOSE=1 to see debug output or to any other non-empty string to make this script completely silent"
 fi
-unset HOME NIXPKGS_CONFIG # Force empty config
+unset HOME # Force empty config
 nix-instantiate --strict --eval-only --xml --show-trace "$(dirname "$0")"/eval-release.nix 2>&1 > /dev/null
diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 401d152941a0..d985ccee245f 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -17,8 +17,7 @@ in
   config = {
 
     environment.variables =
-      { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
-        PAGER = mkDefault "less -R";
+      { PAGER = mkDefault "less -R";
         EDITOR = mkDefault "nano";
         XCURSOR_PATH = [ "$HOME/.icons" ];
       };
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index bf1304ee7ac2..4342948b579d 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -330,6 +330,7 @@ in
         type = types.listOf types.str;
         default =
           [ "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs"
+            "nixpkgs-config=/etc/nix/nixpkgs-config.nix"
             "nixos-config=/etc/nixos/configuration.nix"
             "/nix/var/nix/profiles/per-user/root/channels"
           ];
diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index e07852cd9d32..9fb3b43f21f1 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -24,11 +24,11 @@ in
 , platform ? localSystem.platform
 , crossSystem ? null
 
-, # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
+, # Fallback: The contents of the configuration file found at <nixpkgs-config> or
   # $HOME/.config/nixpkgs/config.nix.
   config ? let
       isDir = path: pathExists (path + "/.");
-      configFile = getEnv "NIXPKGS_CONFIG";
+      configFile = try <nixpkgs-config> "";
       configFile2 = homeDir + "/.config/nixpkgs/config.nix";
       configFile3 = homeDir + "/.nixpkgs/config.nix"; # obsolete
     in
