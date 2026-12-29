From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages_10.hipblas: enable __structuredAttrs and strictDeps
Date: Tue, 29 Dec 2026 21:27:55 +0000
Message-ID: <609130.patch.7bd3cfa07736@nixpkgs.nixlore.dev>
In-Reply-To: <609130@nixpkgs.nixlore.dev>
References: <609130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609130/commits/7bd3cfa0773699e02f326195d1a269408edefdae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/10/hipblas/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/rocm-modules/10/hipblas/default.nix b/pkgs/development/rocm-modules/10/hipblas/default.nix
index cde4c0f2318d..d5e8fb87c70d 100644
--- a/pkgs/development/rocm-modules/10/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblas/default.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas";
   version = "10.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
   ]
