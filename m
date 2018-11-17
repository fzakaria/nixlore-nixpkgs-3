From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] exiv2: 0.27-rc2 -> 0.27
Date: Sat, 17 Nov 2018 13:48:36 +0000
Message-ID: <50496.patch.43cf1e07bb15@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496/commits/43cf1e07bb15b6a90859b3d17008be80702da110
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/exiv2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index 397dce088e2e..ecd11659c885 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -2,13 +2,14 @@
 , cmake }:
 
 stdenv.mkDerivation rec {
-  name = "exiv2-0.27-rc2";
+  name = "exiv2-${version}";
+  version = "0.27";
 
   src = fetchFromGitHub rec {
     owner = "exiv2";
     repo  = "exiv2";
-    rev = "0.27-RC2";
-    sha256 = "04zcfspdg5ypyky3g8p1mxbfy8i083iqbaihnjk6cqnhf6w6pq6r";
+    rev = version;
+    sha256 = "07gagwrankj9igjag95qhwn2cbj5g8n0m26xm9v7cwp0h16xr4a3";
   };
 
   outputs = [ "out" "dev" ];
