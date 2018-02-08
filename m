From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fetchSources: introduce new fetcher
Date: Thu, 08 Feb 2018 21:51:38 +0000
Message-ID: <34755.patch.eb77c083f284@nixpkgs.nixlore.dev>
In-Reply-To: <34755@nixpkgs.nixlore.dev>
References: <34755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34755/commits/eb77c083f28494c1d8e2e0da4f6a4eed60042f2b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

easy multi-arch support
---
 pkgs/build-support/fetchsources/default.nix | 33 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/build-support/fetchsources/default.nix

diff --git a/pkgs/build-support/fetchsources/default.nix b/pkgs/build-support/fetchsources/default.nix
new file mode 100644
index 000000000000..8598349fba5a
--- /dev/null
+++ b/pkgs/build-support/fetchsources/default.nix
@@ -0,0 +1,33 @@
+{ system }:
+# fetchSources is useful when multiple sources are available for a package,
+# usually for binary releases.
+#
+# Since all the sources are being exposed back in the "sources" attribute,
+# it allows for hash-updating scripts to update all of them.
+#
+# This effectively reserves the "sources" attribute on all the fetchers.
+#
+# Example usage:
+#
+#    stdenv.mkDerivation {
+#      name = "foo";
+#      version = "1.0.0";
+#
+#      src = fetchSources {
+#        x86_64-linux = fetchurl {
+#          url = "https://foo.com/foo-amd64-${version}.tar.gz";
+#          sha256 = "...";
+#        };
+#
+#        x86_64-darwin = fetchurl {
+#          url = "https://foo.com/foo-darwin-${version}.tar.gz";
+#          sha256 = "...";
+#        };
+#      } pkgs.system;
+#    };
+#
+sources: key:
+  let
+    fetcher = sources."${key}" or (throw "fetcher for key '${key}' not supported");
+  in
+    fetcher // { inherit sources; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6064c87a251e..ad2ce82b3021 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -281,6 +281,8 @@ with pkgs;
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
+  fetchSources = callPackage ../build-support/fetchsources { };
+
   resolveMirrorURLs = {url}: fetchurl {
     showURLs = true;
     inherit url;
