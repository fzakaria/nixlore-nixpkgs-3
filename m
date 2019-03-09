From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/types: cast `path` type to string, when it is "path"
Date: Sat, 09 Mar 2019 20:40:20 +0000
Message-ID: <57168.patch.38e7c9f96268@nixpkgs.nixlore.dev>
In-Reply-To: <57168@nixpkgs.nixlore.dev>
References: <57168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57168/commits/38e7c9f96268bbfdcb540a5d233d469801297b25
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This handles a specific case, when "path" type was supplied to `types.path`
option. Previously it was converted into store path, because it was used
in other derivations:

```
nix-repl> builtins.toJSON /etc/nixos/configuration.nix
"\"/nix/store/wd12lm99vp1syi3ywala46w4zhnvk83z-configuration.nix\""
```

So making `users.users.alice.home = /home/alice;` would convert `/home/alice`
directory into store path.

I can't think of situation when this is what is expected. State dirs and
password files could have been converted into store paths as well.
Having state dir on ro mount would probably result into error, but
password files were simple enough, so could easily be copied into
`/nix/store` and nobody noticed.

On other hand, we can't cast `types.path` to string always, because
in many places package is provided instead of path. It worked because of
silent casts... I'll leave a TODO for future contributors.

Reported in https://discourse.nixos.org/t/re-use-existing-home-migrating-from-ubuntu/2353
---
 lib/types.nix                         | 11 +++++++++--
 nixos/modules/config/users-groups.nix |  2 +-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index b225119299da..f15dc6825753 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -241,9 +241,16 @@ rec {
 
     path = mkOptionType {
       name = "path";
-      # Hacky: there is no ‘isPath’ primop.
       check = x: builtins.substring 0 1 (toString x) == "/";
-      merge = mergeOneOption;
+      merge = loc: defs: let
+          merged = mergeOneOption loc defs;
+        in if builtins.typeOf merged == "path"
+            then toString merged
+            else merged;
+      # FIXME: in many places types.package should be used instead of types.path
+      # after making types correct everywhere, replace `check` and `merge` with
+      #  check = x: builtins.isString x || builtins.typeOf x == "path";
+      #  merge = loc: defs: toString (mergeOneOption loc defs);
     };
 
     # drop this in the future:
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c3f228c9bcc4..de836247f2a0 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -203,7 +203,7 @@ let
       };
 
       passwordFile = mkOption {
-        type = with types; uniq (nullOr string);
+        type = with types; nullOr path;
         default = null;
         description = ''
           The full path to a file that contains the user's password. The password
