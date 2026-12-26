From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prusa-slicer: fix build with newer clang
Date: Sat, 26 Dec 2026 04:12:37 +0000
Message-ID: <607502.patch.6c25eb67978a@nixpkgs.nixlore.dev>
In-Reply-To: <607502@nixpkgs.nixlore.dev>
References: <607502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607502/commits/6c25eb67978ac4bd8ab065da78d5a58ce6bae0bb
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226041237.pGUgMCyF4UXK8yTSj_iFQJW7Q5BOXeudu3FKsMZ970o@z>

---
 .../pr/prusa-slicer/fix-clang-warnings.patch  | 31 +++++++++++++++++++
 pkgs/by-name/pr/prusa-slicer/package.nix      |  3 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pr/prusa-slicer/fix-clang-warnings.patch

diff --git a/pkgs/by-name/pr/prusa-slicer/fix-clang-warnings.patch b/pkgs/by-name/pr/prusa-slicer/fix-clang-warnings.patch
new file mode 100644
index 000000000000..0c75619c18a3
--- /dev/null
+++ b/pkgs/by-name/pr/prusa-slicer/fix-clang-warnings.patch
@@ -0,0 +1,31 @@
+--- a/src/libslic3r/AABBTreeLines.hpp
++++ b/src/libslic3r/AABBTreeLines.hpp
+@@ -35,7 +35,7 @@
+     {
+         Vec<LineType::Dim, typename LineType::Scalar> nearest_point;
+         const LineType                               &line = lines[primitive_index];
+-        squared_distance = line_alg::distance_to_squared(line, origin.template cast<typename LineType::Scalar>(), &nearest_point);
++        squared_distance = line_alg::distance_to_squared(line, Vec<LineType::Dim, typename LineType::Scalar>(origin.template cast<typename LineType::Scalar>()), &nearest_point);
+         return nearest_point.template cast<ScalarType>();
+     }
+ };
+--- a/src/libslic3r/SupportSpotsGenerator.cpp
++++ b/src/libslic3r/SupportSpotsGenerator.cpp
+@@ -502,7 +502,7 @@
+ 
+     const Linef axis_at_0_0 = {{0, 0}, axis_direction.cast<double>()};
+ 
+-    const double distance = distance_to_infinite_squared(axis_at_0_0, centroid.cast<double>());
++    const double distance = distance_to_infinite_squared(axis_at_0_0, Vec2d(centroid.cast<double>()));
+     return moment_at_0_0 - area * distance;
+ }
+ 
+@@ -613,7 +613,7 @@
+     Vec2f centroid                = integrals.x_i / integrals.area;
+     float extreme_fiber_dist      = line_alg::distance_to(Linef(centroid.head<2>().cast<double>(),
+                                                                 (centroid.head<2>() + Vec2f(line_dir.y(), -line_dir.x())).cast<double>()),
+-                                                          extreme_point.head<2>().cast<double>());
++                                                          Vec2d(extreme_point.head<2>().cast<double>()));
+ 
+     float elastic_section_modulus = second_moment_of_area / extreme_fiber_dist;
+ 
diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 5343db9f9856..d587ff52f270 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -65,6 +65,9 @@ clangStdenv.mkDerivation (finalAttrs: {
     # catch2 3.15 support
     # https://github.com/prusa3d/PrusaSlicer/pull/15462
     ./catch2_3_15.patch
+
+    # backport of https://github.com/prusa3d/PrusaSlicer/commit/eb049a6fac133d827a2316de2b7bfe31bc42dc6e
+    ./fix-clang-warnings.patch
   ];
 
   postPatch = (
