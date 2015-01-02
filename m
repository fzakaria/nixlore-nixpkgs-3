From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] abc: export buildFlags in the preBuild
Date: Fri, 02 Jan 2015 20:53:13 +0000
Message-ID: <5535.patch.c4190b489421@nixpkgs.nixlore.dev>
In-Reply-To: <5535@nixpkgs.nixlore.dev>
References: <5535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5535/commits/c4190b4894214f3db5d258a50d06e2249292e3a7
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/abc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/logic/abc/default.nix b/pkgs/applications/science/logic/abc/default.nix
index 30c36ae29dc8..8d532a342ec3 100644
--- a/pkgs/applications/science/logic/abc/default.nix
+++ b/pkgs/applications/science/logic/abc/default.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ readline ];
+  preBuild = ''
+    export buildFlags="CC=$CC CXX=$CXX LD=$LD"
+  '';
   enableParallelBuilding = true;
   installPhase = ''
     mkdir -p $out/bin
