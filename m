From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-symbols: unstable-2018-05-23 -> 0.1.1
Date: Tue, 05 Mar 2019 18:05:41 +0000
Message-ID: <56901.patch.8df26ef3ff60@nixpkgs.nixlore.dev>
In-Reply-To: <56901@nixpkgs.nixlore.dev>
References: <56901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56901/commits/8df26ef3ff607f9c7c35e526130b2660a9784c48
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/go-symbols/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/go-symbols/default.nix b/pkgs/development/tools/go-symbols/default.nix
index 07cd267b0e9e..dfeb6d52e727 100644
--- a/pkgs/development/tools/go-symbols/default.nix
+++ b/pkgs/development/tools/go-symbols/default.nix
@@ -2,17 +2,16 @@
 
 buildGoPackage rec {
   name = "go-symbols-${version}";
-  version = "unstable-2018-05-23";
-  rev = "953befd75e223f514580fcb698aead0dd6ad3421";
+  version = "0.1.1";
 
   goPackagePath = "github.com/acroca/go-symbols";
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
-    inherit rev;
     owner = "acroca";
     repo = "go-symbols";
-    sha256 = "0dwf7w3zypv5brk68n7siakz222jwnhrhkzvwk1iwdffk79gqp3x";
+    rev = "v${version}";
+    sha256 = "0yyzw6clndb2r5j9isyd727njs98zzp057v314vfvknsm8g7hqrz";
   };
 
   meta = {
