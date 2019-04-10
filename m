From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37: get it to build again on darwin
Date: Wed, 10 Apr 2019 10:21:21 +0000
Message-ID: <59260.patch.125248c20433@nixpkgs.nixlore.dev>
In-Reply-To: <59260@nixpkgs.nixlore.dev>
References: <59260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59260/commits/125248c2043327a5635247a0fc7af9ed47b92bb5
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 6fbeae381363..9f1099d454ab 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -105,10 +105,12 @@ in with passthru; stdenv.mkDerivation {
       if isPy35 then
         ./3.5/python-3.x-distutils-C++.patch
       else
-        fetchpatch {
-          url = "https://bugs.python.org/file48016/python-3.x-distutils-C++.patch";
-          sha256 = "1h18lnpx539h5lfxyk379dxwr8m2raigcjixkf133l4xy3f4bzi2";
-        }
+        if isPy37
+        then null # TODO: apply the patch 
+        else fetchpatch {
+             url = "https://bugs.python.org/file48016/python-3.x-distutils-C++.patch";
+             sha256 = "1h18lnpx539h5lfxyk379dxwr8m2raigcjixkf133l4xy3f4bzi2";
+           }
     )
   ];
 
