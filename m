From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stateEpoch: Prefer using a monotonically number...
Date: Sat, 10 Nov 2018 03:20:11 +0000
Message-ID: <50112.patch.904b85f26a79@nixpkgs.nixlore.dev>
In-Reply-To: <50112@nixpkgs.nixlore.dev>
References: <50112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50112/commits/904b85f26a79b74c8059eb98f26e1dcbcc2d8cd3
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... rather than using the NixOS version.

This change is to reduce the support questions like this:

> I changed `stateVersion` in my `configuration.nix` and NixOS hasn't
> been upgraded to the next release. What gives?

Using the release version as a marker to decide between stateful schemas
is in itself a good idea, but might not be the best interface to present
to the end-users.

Having a monotonically incrementing opaque number will reduce confusion.

The number `100` has been chosen as:

 * It is bigger than 18.09 when compared as a version
 * Allows us to start "at zero" in a new range.

The number would have been `1` if possible, but existing `stateVersion =
xx.yy;` makes it harder to implemented in such a way.
---
 nixos/modules/misc/version.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 8616ca07329d..7a1ef13f3d2b 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -7,6 +7,10 @@ let
 
   gitRepo      = "${toString pkgs.path}/.git";
   gitCommitId  = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
+
+  # Monotonically increasing number, representing the current
+  # "epoch" for configuration files for a freshly installed system.
+  stateEpoch = 100;
 in
 
 {
@@ -48,17 +52,18 @@ in
 
     stateEpoch = mkOption {
       type = types.str;
-      default = cfg.release;
+      default = stateEpoch;
       description = ''
         Every once in a while, a new NixOS release may change
         configuration defaults in a way incompatible with stateful
         data. For instance, if the default version of PostgreSQL
         changes, the new version will probably be unable to read your
-        existing databases. To prevent such breakage, you can set the
-        value of this option to the NixOS release with which you want
-        to be compatible. The effect is that NixOS will option
-        defaults corresponding to the specified release (such as using
-        an older version of PostgreSQL).
+        existing databases. To prevent such breakage, when generating
+        the system configuration, the current value is saved in the
+        configuration to prevent such changes from happening.
+        The effect is that NixOS will use defaults corresponding
+        to the specified moment in time (such as using a specific
+        version of PostgreSQL, or stateful data directories).
       '';
     };
 
