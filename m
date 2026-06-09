From: "Liam White" <whiteln@ornl.gov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] geometry-central: init at 1.1.0
Date: Tue, 09 Jun 2026 12:58:52 +0000
Message-ID: <529925.patch.3450fb7d1d94@nixpkgs.nixlore.dev>
In-Reply-To: <529925@nixpkgs.nixlore.dev>
References: <529925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529925/commits/3450fb7d1d9460b13c42048147ba33bf3c9e0223
X-GitHub-Login: liamnwhite1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260609125852.tkfDNuU1Itv7RFY1z2w69tiDdZOoGuthr1cW3HVusgI@z>

---
 pkgs/by-name/ge/geometry-central/package.nix | 61 ++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ge/geometry-central/package.nix

diff --git a/pkgs/by-name/ge/geometry-central/package.nix b/pkgs/by-name/ge/geometry-central/package.nix
new file mode 100644
index 000000000000..8f3d929d960d
--- /dev/null
+++ b/pkgs/by-name/ge/geometry-central/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  eigen,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geometry-central";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nmwsharp";
+    repo = "geometry-central";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ipQoLqieAp1KImfCMnUxaqq+7R1//HuNeNlhRkbDt9U=";
+    fetchSubmodules = true;
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  propagatedBuildInputs = [
+    eigen
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeOptionType "path" "GC_EIGEN_LOCATION" "${lib.getDev eigen}/include/eigen3")
+    (lib.cmakeBool "SUITESPARSE" false)
+  ];
+
+  meta = {
+    description = "Geometry-central is a modern C++ library of data structures and algorithms for geometry processing, with a particular focus on surface meshes.";
+    longDescription = ''
+      Geometry-central is a modern C++ library of data structures and algorithms for geometry processing, with a particular focus on surface meshes.
+
+      Features include:
+
+      - A polished surface mesh class, with efficient support for mesh modification, and a system of containers for associating data with mesh elements.
+      - Implementations of canonical geometric quantities on surfaces, ranging from normals and curvatures to tangent vector bases to operators from discrete differential geometry.
+      - A suite of powerful algorithms, including computing distances on surface, generating direction fields, and manipulating intrinsic Delaunay triangulations.
+      - A coherent set of sparse linear algebra tools, based on Eigen and augmented to automatically utilize better solvers if available on your system.
+    '';
+    homepage = "https://geometry-central.net";
+    changelog = "https://github.com/nmwsharp/geometry-central/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      nmwsharp
+      liamnwhite1
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
