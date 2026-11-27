From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dartsim: use system fcl
Date: Fri, 27 Nov 2026 20:22:28 +0000
Message-ID: <594333.patch.37163f99fabd@nixpkgs.nixlore.dev>
In-Reply-To: <594333@nixpkgs.nixlore.dev>
References: <594333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594333/commits/37163f99fabdfebf4000df025df26778d2007bd7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index 61e08c9b955a..4e01fe476377 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "DART_VERBOSE" true)
     (lib.cmakeBool "DART_BUILD_DARTPY" pythonSupport)
     (lib.cmakeBool "DART_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "DART_USE_SYSTEM_FCL" true)
     (lib.cmakeBool "DART_USE_SYSTEM_GOOGLEBENCHMARK" true)
     (lib.cmakeBool "DART_USE_SYSTEM_GOOGLETEST" true)
     (lib.cmakeBool "DART_USE_SYSTEM_IMGUI" true)
