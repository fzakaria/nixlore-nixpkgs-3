From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! don't make devdoc on darwin
Date: Thu, 28 Mar 2019 07:55:14 +0000
Message-ID: <58474.patch.fb00a2b5a108@nixpkgs.nixlore.dev>
In-Reply-To: <58474@nixpkgs.nixlore.dev>
References: <58474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58474/commits/fb00a2b5a108dafaa044630259f136ae6a197149
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 99de2da67d37..4488e697ecd8 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -17,7 +17,7 @@ in stdenv.mkDerivation rec {
     sha256 = "1lnxldmv1a12dq5h0dlq5jyzl4w75k76dp8cn360x2ijlm9w5h6j";
   };
 
-  outputs = [ "bin" "dev" "out" ] ++ optional stdenv.isDarwin "devdoc";
+  outputs = [ "bin" "dev" "out" ] ++ optional !stdenv.isDarwin "devdoc";
 
   nativeBuildInputs = [
     meson ninja
