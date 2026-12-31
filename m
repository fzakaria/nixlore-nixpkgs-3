From: "ikv-ops" <318272516+ikv-ops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] jq: enable LTO
Date: Thu, 31 Dec 2026 11:25:27 +0000
Message-ID: <609787.patch.b81b0b47cc7c@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/b81b0b47cc7c358e0ca8792b65e6a6500208c08d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112527.iqoRGqGiGFcmy4gve_0otXV-vLT6XJZEw0kJ18YNr5M@z>

---
 pkgs/by-name/jq/jq/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index afd26c2c2aed..d9ea2ee33747 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -63,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-flto -ffat-lto-objects -fno-semantic-interposition";
+  };
+
   buildInputs = lib.optionals onigurumaSupport [ oniguruma ];
   nativeBuildInputs = [
     removeReferencesTo
