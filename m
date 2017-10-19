From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Enable checks and remove unnecessary lines.
Date: Thu, 19 Oct 2017 06:27:17 +0000
Message-ID: <30568.patch.bb47bea024e6@nixpkgs.nixlore.dev>
In-Reply-To: <30568@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568/commits/bb47bea024e692ed6c983bda2b48e7a25f377098
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/theft/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
index 00534413c7bb..909df510dff7 100644
--- a/pkgs/development/libraries/theft/default.nix
+++ b/pkgs/development/libraries/theft/default.nix
@@ -12,12 +12,10 @@ stdenv.mkDerivation rec {
   };
 
   preConfigure = "patchShebangs ./scripts/mk_bits_lut";
-  # doCheck = true;
-  
-  propagatedBuildInputs = [ ];
-
-  buildInputs = [ ];
 
+  doCheck = true;
+  checkTarget = "test";
+  
   installFlags = [ "PREFIX=$(out)" ];
   postInstall = ''
       install -m644 vendor/greatest.h $out/include/
