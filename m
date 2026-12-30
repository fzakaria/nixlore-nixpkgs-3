From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coal: fix out-of-bounds read in octree tobytes
Date: Wed, 30 Dec 2026 08:51:14 +0000
Message-ID: <609341.patch.dbc725659d9e@nixpkgs.nixlore.dev>
In-Reply-To: <609341@nixpkgs.nixlore.dev>
References: <609341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609341/commits/dbc725659d9e06ea4d9f20841c417fdf20f660f2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinterpret the scalar pointer as bytes before copying, and strengthen the regression test. This fixes the coal-octree crash on Darwin.

Upstream issue: https://github.com/coal-library/coal/issues/835
---
 pkgs/by-name/co/coal/fix-octree-tobytes.patch | 58 +++++++++++++++++++
 pkgs/by-name/co/coal/package.nix              |  5 ++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/co/coal/fix-octree-tobytes.patch

diff --git a/pkgs/by-name/co/coal/fix-octree-tobytes.patch b/pkgs/by-name/co/coal/fix-octree-tobytes.patch
new file mode 100644
index 000000000000..17f9239a3a61
--- /dev/null
+++ b/pkgs/by-name/co/coal/fix-octree-tobytes.patch
@@ -0,0 +1,58 @@
+Subject: [PATCH] Fix out-of-bounds read in OcTree::tobytes()
+
+box_pos.data() points to three CoalScalar values. Adding
+sizeof(CoalScalar) * 3 to that pointer advances by that many scalars,
+not bytes, causing an out-of-bounds read. Reinterpret the pointer as
+uint8_t before copying the intended byte range.
+
+Strengthen the test to verify the returned bytes against toBoxes().
+
+Fixes: https://github.com/coal-library/coal/issues/835
+---
+ include/coal/octree.h |  9 ++++++---
+ test/octree.cpp       | 11 +++++++++--
+ 2 files changed, 15 insertions(+), 5 deletions(-)
+
+diff --git a/include/coal/octree.h b/include/coal/octree.h
+index e3e905bf..f1fc97af 100644
+--- a/include/coal/octree.h
++++ b/include/coal/octree.h
+@@ -212,9 +212,12 @@ class COAL_DLLAPI OcTree : public CollisionGeometry {
+          it != end; ++it) {
+       const Vec3s box_pos =
+           Eigen::Map<Vec3sloat>(&it.getCoordinate().x()).cast<CoalScalar>();
+-      if (isNodeOccupied(&*it))
+-        std::copy(box_pos.data(), box_pos.data() + sizeof(CoalScalar) * 3,
+-                  std::back_inserter(bytes));
++      if (isNodeOccupied(&*it)) {
++        const uint8_t* box_pos_bytes =
++            reinterpret_cast<const uint8_t*>(box_pos.data());
++        std::copy_n(box_pos_bytes, 3 * sizeof(CoalScalar),
++                    std::back_inserter(bytes));
++      }
+     }
+
+     return bytes;
+diff --git a/test/octree.cpp b/test/octree.cpp
+index d7f3b5d3..fb9160a3 100644
+--- a/test/octree.cpp
++++ b/test/octree.cpp
+@@ -134,9 +134,16 @@ BOOST_AUTO_TEST_CASE(octree_mesh) {
+
+   // Test tobytes()
+   {
++    const std::vector<Vec6s> boxes = envOctree.toBoxes();
+     const std::vector<uint8_t> bytes = envOctree.tobytes();
+-    BOOST_CHECK(bytes.size() > 0 && bytes.size() <= envOctree.toBoxes().size() *
+-                                                        3 * sizeof(CoalScalar));
++    BOOST_REQUIRE(!boxes.empty());
++    BOOST_REQUIRE_EQUAL(bytes.size(),
++                        boxes.size() * 3 * sizeof(CoalScalar));
++    const uint8_t* first_box =
++        reinterpret_cast<const uint8_t*>(boxes.front().data());
++    BOOST_CHECK_EQUAL_COLLECTIONS(
++        bytes.begin(), bytes.begin() + 3 * sizeof(CoalScalar), first_box,
++        first_box + 3 * sizeof(CoalScalar));
+   }
+
+   std::vector<Transform3s> transforms;
diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
index 98d764680a91..32452cf61078 100644
--- a/pkgs/by-name/co/coal/package.nix
+++ b/pkgs/by-name/co/coal/package.nix
@@ -22,7 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lCTybqJPP7CuqdACjzuiR/kufu6fJxKhpa71/Z3oWXA=";
   };
 
+  # Fix an out-of-bounds read in OcTree::tobytes() that crashes on Darwin.
+  # https://github.com/coal-library/coal/issues/835
+  patches = [ ./fix-octree-tobytes.patch ];
+
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
 
