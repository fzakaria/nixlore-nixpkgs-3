From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] libxslt: prevent empty string in configureFlags
Date: Mon, 21 Dec 2026 06:13:59 +0000
Message-ID: <605356.patch.85fc57cce419@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/85fc57cce41926dcce12641cf8e9cb50837dc4d2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxslt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxslt/package.nix b/pkgs/by-name/li/libxslt/package.nix
index 4e6561d0c271..60c3f841142c 100644
--- a/pkgs/by-name/li/libxslt/package.nix
+++ b/pkgs/by-name/li/libxslt/package.nix
@@ -96,8 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     (lib.withFeature pythonSupport "python")
-    (lib.optionalString pythonSupport "PYTHON=${python3.pythonOnBuildForHost.interpreter}")
     (lib.withFeature cryptoSupport "crypto")
+  ]
+  ++ lib.optionals pythonSupport [
+    "PYTHON=${python3.pythonOnBuildForHost.interpreter}"
   ];
 
   enableParallelBuilding = true;
