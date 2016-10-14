From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fetchdata: new function
Date: Fri, 14 Oct 2016 09:28:37 +0000
Message-ID: <19540.patch.b4afb21e61b5@nixpkgs.nixlore.dev>
In-Reply-To: <19540@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540/commits/b4afb21e61b56e8fd7cd775c5cd740979aee1467
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdata/default.nix | 46 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  5 +++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/build-support/fetchdata/default.nix

diff --git a/pkgs/build-support/fetchdata/default.nix b/pkgs/build-support/fetchdata/default.nix
new file mode 100644
index 000000000000..6e9c495cb1b2
--- /dev/null
+++ b/pkgs/build-support/fetchdata/default.nix
@@ -0,0 +1,46 @@
+{ fetchers }:
+
+# One fetcher to rule them all.
+#
+# The input should only be pure nix data, no function calls.
+#
+# Example usage:
+#
+#    fetchurl {
+#      url = "http://example.com/archive.tar.gz";
+#      sha256 = "...";
+#    };
+#
+# Becomes:
+#
+#    fetchdata {
+#      url = "http://example.com/archive.tar.gz";
+#      sha256 = "...";
+#    }
+#
+# If the data is not for fetchurl, it's possible to pass a "fetcher"
+# attribute:
+#
+#    fetchdata {
+#      fetcher = "fetchFromGitHub";
+#      repo    = "someone";
+#      repo    = "something";
+#      rev     = "v1.0";
+#      sha256  = "...";
+#    }
+#
+# Which means that the attributes can now be imported
+#
+#    fetchdata (import ./source.nix);
+#
+# That's the whole point of this function.
+#
+{ fetcher ? "fetchurl", ... }@attrs:
+  let
+    # TODO: add heuristic based on the input data instead
+    fetcher' =
+      fetchers."${fetcher}" or
+        (throw "fetcher of type `${fetcher}' not supported");
+    attrs' = builtins.removeAttrs attrs ["fetcher"];
+  in
+    fetcher' attrs'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a49f4a1a1822..fc194c9373bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -262,6 +262,11 @@ in
   } // removeAttrs args [ "repo" "rev" ]) // { inherit rev; };
 
   fetchNuGet = callPackage ../build-support/fetchnuget { };
+
+  fetchdata = callPackage ../build-support/fetchdata {
+    fetchers = pkgs;
+  };
+
   buildDotnetPackage = callPackage ../build-support/build-dotnet-package { };
 
   resolveMirrorURLs = {url}: fetchurl {
