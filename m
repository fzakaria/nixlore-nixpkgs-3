From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustcMaster: Missing paren in error message
Date: Thu, 08 Jan 2015 08:50:55 +0000
Message-ID: <5636.patch.f7092bb9d8bd@nixpkgs.nixlore.dev>
In-Reply-To: <5636@nixpkgs.nixlore.dev>
References: <5636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5636/commits/f7092bb9d8bdae1a57864856bad0646b66d552f6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rustc/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rustc/common.nix b/pkgs/development/compilers/rustc/common.nix
index 915b54666346..8debb4342dac 100644
--- a/pkgs/development/compilers/rustc/common.nix
+++ b/pkgs/development/compilers/rustc/common.nix
@@ -21,7 +21,7 @@
     then "i686-apple-darwin"
     else if stdenv.system == "x86_64-darwin"
     then "x86_64-apple-darwin"
-    else abort "no snapshot to bootstrap for this platform (missing target triple";
+    else abort "no snapshot to bootstrap for this platform (missing target triple)";
 
   meta = with stdenv.lib; {
     homepage = http://www.rust-lang.org/;
