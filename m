From: "Russell O'Connor" <roconnor@blockstream.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compcert: adding clightgen to the build
Date: Wed, 01 Feb 2017 00:12:49 +0000
Message-ID: <22330.patch.d6d0691c00ee@nixpkgs.nixlore.dev>
In-Reply-To: <22330@nixpkgs.nixlore.dev>
References: <22330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22330/commits/d6d0691c00ee96b542b53fba0dbc744614c18a9e
X-GitHub-Login: roconnor-blockstream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clightgen is a tool for coverting C to C-light.
This patch enable the build of this tool which is added to $out/bin/.
---
 pkgs/development/compilers/compcert/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/compcert/default.nix b/pkgs/development/compilers/compcert/default.nix
index f5554ee0ce39..20d4a430ac4b 100644
--- a/pkgs/development/compilers/compcert/default.nix
+++ b/pkgs/development/compilers/compcert/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   configurePhase = ''
     substituteInPlace ./configure --replace pl2 pl3
     substituteInPlace ./configure --replace '{toolprefix}gcc' '{toolprefix}cc'
-    ./configure -prefix $out -toolprefix ${tools}/bin/ '' +
+    ./configure -clightgen -prefix $out -toolprefix ${tools}/bin/ '' +
     (if stdenv.isDarwin then "ia32-macosx" else "ia32-linux");
 
   installTargets = "documentation install";
