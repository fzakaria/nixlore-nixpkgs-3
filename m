From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fetchOneOf: easy multi-arch support
Date: Fri, 14 Oct 2016 09:28:38 +0000
Message-ID: <19540.patch.589670a38f79@nixpkgs.nixlore.dev>
In-Reply-To: <19540@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540/commits/589670a38f79febc7557c152702155957ab7d7fb
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdata/one-of.nix | 36 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/build-support/fetchdata/one-of.nix

diff --git a/pkgs/build-support/fetchdata/one-of.nix b/pkgs/build-support/fetchdata/one-of.nix
new file mode 100644
index 000000000000..196402772e3d
--- /dev/null
+++ b/pkgs/build-support/fetchdata/one-of.nix
@@ -0,0 +1,36 @@
+{ lib, fetchdata }:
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
+  attrs = data."${key}" or (throw "`${key}' is not available as a source");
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
index fc194c9373bf..9aa79f576983 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -267,6 +267,8 @@ in
     fetchers = pkgs;
   };
 
+  fetchOneOf = callPackage ../build-support/fetchdata/one-of.nix { };
+
   buildDotnetPackage = callPackage ../build-support/build-dotnet-package { };
 
   resolveMirrorURLs = {url}: fetchurl {
