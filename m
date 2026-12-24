From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems, lib.platforms: avoid shallow recursiveUpdate and chained list concats
Date: Thu, 24 Dec 2026 20:38:27 +0000
Message-ID: <607033.patch.26e3cbbe1a01@nixpkgs.nixlore.dev>
In-Reply-To: <607033@nixpkgs.nixlore.dev>
References: <607033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607033/commits/26e3cbbe1a014017ae70fff5ad64571b55af053f
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/platforms/generate.nix | 31 ++++++++++++++++---------------
 lib/systems/examples.nix   |  2 +-
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
index b4a95441c39e..7d58eb78d184 100644
--- a/lib/platforms/generate.nix
+++ b/lib/platforms/generate.nix
@@ -178,35 +178,36 @@ in
   darwin = filterDoubles predicates.isDarwin;
   freebsd = filterDoubles predicates.isFreeBSD;
   # Should be better, but MinGW is unclear.
-  gnu =
-    filterDoubles (matchAttrs {
+  gnu = builtins.concatLists [
+    (filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnu;
-    })
-    ++ filterDoubles (matchAttrs {
+    }))
+    (filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnueabi;
-    })
-    ++ filterDoubles (matchAttrs {
+    }))
+    (filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnueabihf;
-    })
-    ++ filterDoubles (matchAttrs {
+    }))
+    (filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabin32;
-    })
-    ++ filterDoubles (matchAttrs {
+    }))
+    (filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabi64;
-    })
-    ++ filterDoubles (matchAttrs {
+    }))
+    (filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabielfv1;
-    })
-    ++ filterDoubles (matchAttrs {
+    }))
+    (filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabielfv2;
-    });
+    }))
+  ];
   illumos = filterDoubles predicates.isSunOS;
   linux = filterDoubles predicates.isLinux;
   netbsd = filterDoubles predicates.isNetBSD;
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 727007bc13c7..ee01b6651bd3 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -183,7 +183,7 @@ rec {
   };
 
   # https://github.com/loongson/la-softdev-convention/blob/master/la-softdev-convention.adoc#10-operating-system-package-build-requirements
-  loongarch64-linux = lib.recursiveUpdate platforms.loongarch64-multiplatform {
+  loongarch64-linux = platforms.loongarch64-multiplatform // {
     config = "loongarch64-unknown-linux-gnu";
   };
   loongarch64-linux-embedded = lib.recursiveUpdate platforms.loongarch64-multiplatform {
