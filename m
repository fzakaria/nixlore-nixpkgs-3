From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] Support single value env keys - for GDK_PIXBUF_MODULE_FILE
Date: Sun, 12 Apr 2020 20:51:11 +0000
Message-ID: <85103.patch.dda939a20d3a@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/dda939a20d3a8830efe396b60cc9694114a27e79
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 2c78a6878c87..e063e795beb8 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -25,6 +25,11 @@ let
       wrapOut = {
         XDG_DATA_DIRS = "$out/share";
       };
+      # If you want an environment variable have a single value and that's it,
+      # put it here:
+      singleValue = [
+        "GDK_PIXBUF_MODULE_FILE"
+      ];
     };
     # recursive function that goes deep through the dependency graph of a given
     # list of packages and creates a list of all buildInputs they all depend
@@ -109,7 +114,16 @@ let
         # TODO: make sure this works with any separator according to encyclopedia.separators
         sep = encyclopedia.separators.${key} or ":"; # default separator used for most wrappings
       in
-        "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
+        if builtins.elem key encyclopedia.singleValue then
+          if (builtins.length value) > 1 then
+            abort "neowrap.nix: there are two derivations in all of the \
+            inputs of: ${builtins.toJSON allPkgs} that set ${key} to a value via a passthru, this \
+            needs to be fixed via the passthrus of the derivations from this list: ${builtins.toJSON envPkgs}"
+          else
+            # Should this be "--set" ?
+            "--set-default ${key} ${builtins.elemAt value 0}"
+        else
+          "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
       )
     ) envInfoWithLocal;
     # makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
