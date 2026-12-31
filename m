From: "Karolis Stasaitis" <contact@karstx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scopehal-apps: darwin build fix
Date: Thu, 31 Dec 2026 19:47:07 +0000
Message-ID: <609931.patch.09b504ec012d@nixpkgs.nixlore.dev>
In-Reply-To: <609931@nixpkgs.nixlore.dev>
References: <609931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609931/commits/09b504ec012dcec9d7b8a8057a428f8c013dcefd
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scopehal-apps/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index ecc9c9a8f7ec..b9b5ddcf65b5 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -86,6 +86,11 @@ stdenv.mkDerivation {
     "-DNGSCOPECLIENT_PACKAGE_VERSION_LONG=v${version}-0"
   ];
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    # vendored imgui reads g_FunctionsLoaded only in asserts, which release builds compile out
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-global";
+  };
+
   patches = [
     ./remove-required-lsb-release.patch
   ]
