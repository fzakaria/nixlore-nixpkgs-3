From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.dnspython: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:20 +0000
Message-ID: <607736.patch.38b99a96a38f@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/38b99a96a38f3d40b6e9e9da788f4af4a30bcd02
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnspython/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index d9c01998c3a5..a116db6d6b8e 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -52,10 +52,7 @@ buildPythonPackage rec {
   ]
   ++ lib.optional stdenv.hostPlatform.is32bit "test_valid_signature_calendar_time";
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.9.21,<0.14.0' "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   # disable network on all builds (including darwin)
   # see https://github.com/NixOS/nixpkgs/issues/356803
