From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/67] rocmPackages_10.rocm-bandwidth-test: remove as end of life
Date: Mon, 07 Dec 2026 13:05:15 +0000
Message-ID: <598757.patch.cddf55188169@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/cddf55188169d22a799664fccc47f69cbaba83b7
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130515.yFm9R7P3DaPWdDc6sendGjLreDz8dFj57cSnX0oeJLQ@z>

---
 pkgs/development/rocm-modules/10/default.nix  | 10 +++--
 .../10/rocm-bandwidth-test/default.nix        | 43 -------------------
 2 files changed, 6 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rocm-bandwidth-test/default.nix

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index bd58cb17f8ed..3aa7fdf861d2 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -247,16 +247,18 @@ let
           ) { } attrPaths;
       };
 
-      #rocm-bandwidth-test = self.callPackage ./rocm-bandwidth-test {
-      #  rocmPackages = self;
-      #};
-
       rocm-tests = self.callPackage ./rocm-tests {
         rocmPackages = self;
       };
     }
     ## legacy aliases ##
     // lib.optionalAttrs config.allowAliases {
+
+      rocm-bandwidth-test = throw ''
+        'rocm-bandwidth-test' has been removed as it is no longer maintained upstream. It is
+        replaced by ROCm TransferBench or ROCm Validation Suite which bundles TransferBench.
+      ''; # Added 2026-10-14
+
       rpp-opencl = throw ''
         'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
         Use 'rpp' or 'rpp-cpu' instead.
diff --git a/pkgs/development/rocm-modules/10/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/10/rocm-bandwidth-test/default.nix
deleted file mode 100644
index f3f1b6709538..000000000000
--- a/pkgs/development/rocm-modules/10/rocm-bandwidth-test/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rocmPackages,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocm-bandwidth-test";
-  version = "6.3.3";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocm_bandwidth_test";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-dHyfYpRB13wUvim152nZ61McZOQ1zUZFx4dUo2vVqZM=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [ rocmPackages.rocm-runtime ];
-
-  cmakeFlags = [
-    (lib.cmakeFeature "ROCT_INC_DIR" "${rocmPackages.rocm-runtime}/include/libhsakmt")
-  ];
-
-  meta = {
-    description = "Bandwidth test for AMD GPUs supported by ROCm";
-    homepage = "https://github.com/ROCm/rocm_bandwidth_test";
-    changelog = "https://github.com/ROCm/rocm_bandwidth_test/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    mainProgram = "rocm-bandwidth-test";
-    maintainers = with lib.maintainers; [ fangpen ];
-    teams = [ lib.teams.rocm ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
