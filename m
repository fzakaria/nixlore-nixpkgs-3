From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ducc0: fix build
Date: Tue, 29 Dec 2026 22:04:56 +0000
Message-ID: <609156.patch.23ab1aba49dd@nixpkgs.nixlore.dev>
In-Reply-To: <609156@nixpkgs.nixlore.dev>
References: <609156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609156/commits/23ab1aba49dde461691fdcff40c44daaa11edb4c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ducc0/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
index 88ea952ccb17..7696362c36f4 100644
--- a/pkgs/development/python-modules/ducc0/default.nix
+++ b/pkgs/development/python-modules/ducc0/default.nix
@@ -34,8 +34,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-y7YeaSF4fb++26lPNGTdZ6XMgGQnwy0pu1wSAmc/y3s=";
   };
 
+  # Drop the upper bound from the free-threaded Python CI workaround, but keep
+  # the lower bound required by minimum-version = "build-system.requires":
+  # https://github.com/mreineck/ducc/issues/78
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail '"pybind11>=2.13.6",' ""
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"pybind11>=2.13.6",' \
+        "" \
+      --replace-fail \
+        '"scikit-build-core>=1.0,<1.1",' \
+        '"scikit-build-core>=1.0",'
   '';
 
   env = {
