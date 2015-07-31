From: "Anton Fedotov" <ad.fedotov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: set attribute isGNU = true
Date: Fri, 31 Jul 2015 14:03:11 +0000
Message-ID: <9066.patch.09b611ee8efc@nixpkgs.nixlore.dev>
In-Reply-To: <9066@nixpkgs.nixlore.dev>
References: <9066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9066/commits/09b611ee8efc3a2b1ee2c8a464ff590c47de5799
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ccache/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index 0762d175e89d..32a783cef8fa 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   passthru = {
     # A derivation that provides gcc and g++ commands, but that
     # will end up calling ccache for the given cacheDir
-    links = extraConfig : (runCommand "ccache-links" { passthru.gcc = gcc; }
+    links = extraConfig : (runCommand "ccache-links" { passthru.gcc = gcc; passthru.isGNU = true; }
       ''
         mkdir -p $out/bin
         if [ -x "${gcc.cc}/bin/gcc" ]; then
