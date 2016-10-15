From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] fetchOneOf: easy multi-arch support
Date: Sat, 15 Oct 2016 16:05:26 +0000
Message-ID: <19582.patch.5d296868277d@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582/commits/5d296868277d640863cd2692ec4c431fe71fca38
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for binary releases
---
 pkgs/build-support/fetch-one-of/default.nix | 46 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  5 +++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/build-support/fetch-one-of/default.nix

diff --git a/pkgs/build-support/fetch-one-of/default.nix b/pkgs/build-support/fetch-one-of/default.nix
new file mode 100644
index 000000000000..d9f25f9a6a16
--- /dev/null
+++ b/pkgs/build-support/fetch-one-of/default.nix
@@ -0,0 +1,46 @@
+{ lib, fetchers }:
+
+# Similar to fetchdata but allows to switch on an attribute
+#
+# Example usage:
+#
+#     fetchmulti stdenv.system {
+#        "x86_64-linux" = {
+#          url = "http://example.com/x86-linux.tar.gz";
+#          sha256 = "...";
+#        };
+#        "i686-linux" = {
+#          url = "http://example.com/i686-linux.tar.gz";
+#          sha256 = "...";
+#        };
+#     }
+#
+# All the urls are exposed on the `all' attribute which allows to run
+# `nix-fetchetch-url -A mypackage.src.all` to calculate the checksums of the:q
+#
+# FIXME: right now nix-prefetch-url only work if one of the keys match the
+#        current plaform
+#
+key: data:
+let
+  fetchdata = { fetcher ? "fetchurl", ... }@attrs:
+    let
+      # TODO: add heuristic based on the input data instead
+      fetcher' =
+        fetchers."${fetcher}" or
+          (throw "fetcher of type `${fetcher}' not supported");
+      attrs' = builtins.removeAttrs attrs ["fetcher"];
+    in
+      fetcher' attrs';
+
+  attrs = data."${key}" or (throw "source for `${key}' is not available");
+
+  # A list of all the fetcher urls
+  urls = lib.foldl
+    (sum: v: ((fetchdata v).urls or []) ++ sum)
+    []
+    (builtins.attrValues data);
+in
+  (fetchdata attrs) // { all = { inherit urls; }; }
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a49f4a1a1822..43d9127d657c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -262,6 +262,11 @@ in
   } // removeAttrs args [ "repo" "rev" ]) // { inherit rev; };
 
   fetchNuGet = callPackage ../build-support/fetchnuget { };
+
+  fetchOneOf = callPackage ../build-support/fetch-one-of {
+    fetchers = pkgs;
+  };
+
   buildDotnetPackage = callPackage ../build-support/build-dotnet-package { };
 
   resolveMirrorURLs = {url}: fetchurl {
