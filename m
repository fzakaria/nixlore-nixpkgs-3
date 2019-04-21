From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gem-config: fix mini_racer build
Date: Sun, 21 Apr 2019 19:58:02 +0000
Message-ID: <59981.patch.3161371f7ac6@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981/commits/3161371f7ac6b0990ed1fc1150700d698406e1e1
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 14c261cfe6b2..f5825aaf1c9b 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -227,13 +227,11 @@ in
   mini_racer = attrs: {
     dontBuild = false;
     buildInputs = [ v8 ];
-    buildFlags = [
-      "--with-cflags=-I${libcxx}/include/c++/v1"
-      "--with-ldflags=-L${libcxx}/lib"
-    ];
-    # TODO: Actually fix mini_racer build failure
-    installPhase = ''
-      mkdir $out
+    # v8.h includes <memory> which is C++ syntax,
+    # but conftest.c is .c not .cc, hence -x c++ must be supplied to gcc.
+    patchPhase = ''
+      sed -i ./ext/mini_racer_extension/extconf.rb \
+          -e 's/^\$CPPFLAGS += " -std=c++0x"/$CPPFLAGS += " -x c++"\n\0/'
     '';
   };
 
