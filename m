From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] syncthingtray: enable strictDeps and structuredAttrs
Date: Tue, 15 Dec 2026 13:05:58 +0000
Message-ID: <602766.patch.9d612e56b4de@nixpkgs.nixlore.dev>
In-Reply-To: <602766@nixpkgs.nixlore.dev>
References: <602766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602766/commits/9d612e56b4de1fe88a3902a19ffd45d8a1686116
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215130558.Tvi-JDjGI2b-1isJmkWfZE6sWp-t6_hpsUfRUEe8YPc@z>

(cherry picked from commit 265deffdbd1150cbba99f71275001837e53601f4)
---
 pkgs/by-name/sy/syncthingtray/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 487692da34f5..9bf55d64d439 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -61,18 +61,21 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals kioPluginSupport [ kdePackages.kio ]
   ++ lib.optionals plasmoidSupport [ kdePackages.libplasma ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     kdePackages.wrapQtAppsHook
     cmake
     kdePackages.qttools
-    # Although these are test dependencies, we add them anyway so that we test
-    # whether the test units compile. On Darwin we don't run the tests but we
-    # still build them.
-    cppunit
-    syncthing
+    syncthing # Server started by the tests
   ]
   ++ lib.optionals plasmoidSupport [ kdePackages.extra-cmake-modules ];
 
+  checkInputs = [
+    cppunit
+  ];
+
   # syncthing server seems to hang on darwin, causing tests to fail.
   doCheck = !stdenv.hostPlatform.isDarwin;
   preCheck = ''
