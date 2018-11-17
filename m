From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corgi: 0.2.3 -> 0.2.4
Date: Sat, 17 Nov 2018 06:37:34 +0000
Message-ID: <50488.patch.fb3e78af88b3@nixpkgs.nixlore.dev>
In-Reply-To: <50488@nixpkgs.nixlore.dev>
References: <50488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50488/commits/fb3e78af88b302751bbf805bc31cac9a5109f3f3
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/corgi/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/corgi/default.nix b/pkgs/development/tools/corgi/default.nix
index 94596ab68afa..b7772dd659fa 100644
--- a/pkgs/development/tools/corgi/default.nix
+++ b/pkgs/development/tools/corgi/default.nix
@@ -2,15 +2,16 @@
 
 buildGoPackage rec {
   name = "corgi-${rev}";
-  rev = "v0.2.3";
+  rev = "v0.2.4";
 
   goPackagePath = "github.com/DrakeW/corgi";
 
   src = fetchFromGitHub {
+    inherit rev;
+
     owner = "DrakeW";
     repo = "corgi";
-    inherit rev;
-    sha256 = "0ahwpyd6dac04qw2ak51xfbwkr42sab1gkhh52i7hlcy12jpwl8q";
+    sha256 = "0h9rjv1j129n1ichwpiiyspgim1273asi3s6hgizvbc75gbbb8fn";
   };
 
   goDeps = ./deps.nix;
