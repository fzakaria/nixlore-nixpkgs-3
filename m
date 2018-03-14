From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] gettext: fixup
Date: Wed, 14 Mar 2018 19:24:41 +0000
Message-ID: <37012.patch.0a2ef0435973@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012/commits/0a2ef043597359f48b071153aa008336b0fd14de
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index e5795951bf75..c3a74f73663a 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   buildInputs = stdenv.lib.optional (!stdenv.isLinux && !hostPlatform.isCygwin) libiconv;
 
   setupHook = ./gettext-setup-hook.sh;
-  gettextNeedsLdflags = !hostPlatform.libc != "glibc";
+  gettextNeedsLdflags = hostPlatform.libc != "glibc";
 
   enableParallelBuilding = true;
 
