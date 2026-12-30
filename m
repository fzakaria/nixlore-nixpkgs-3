From: "Lilly" <me@lillycham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.stdenv.hooks.strip: init
Date: Wed, 30 Dec 2026 13:15:52 +0000
Message-ID: <609421.patch.d8cb0f6ec9df@nixpkgs.nixlore.dev>
In-Reply-To: <609421@nixpkgs.nixlore.dev>
References: <609421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609421/commits/d8cb0f6ec9df79dedb33aac3a80b8e7524e6cab1
X-GitHub-Login: lillycham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/test/stdenv/hooks.nix | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index 38e17095f8fa..d60b0cf0a117 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -173,5 +173,35 @@
       touch $out
     '';
   };
-  # TODO: add strip
+  strip = stdenv.mkDerivation {
+    name = "test-strip";
+    buildCommand = ''
+      mkdir -p $out/lib
+      cat > foo.c <<EOF
+      struct only_in_debug_info { int x; };
+      char pad[PAD] = { 1 };
+      int foo(struct only_in_debug_info *p) { return p->x + pad[0]; }
+      EOF
+      $CC -g -DPAD=1 -c foo.c -o small.o
+      $CC -g -DPAD=2000000 -c foo.c -o large.o
+
+      # enough files for more than one batch, with files that strip rejects between them
+      for i in {1..150}; do
+        cp small.o $out/lib/small$i.o
+        echo "not an object file" > $out/lib/$i.js
+      done
+      cp large.o $out/lib/large1.o
+      cp large.o $out/lib/large2.o
+
+      # confirm there is something to strip
+      [[ $(grep -l only_in_debug_info $out/lib/*.o | wc -l) == 152 ]]
+
+      prefix=$out _doStrip
+
+      (! grep -l only_in_debug_info $out/lib/*.o) || (echo "debug info was not stripped" && exit 1)
+      # confirm the rest of the object files is still there
+      [[ $($NM $out/lib/*.o | grep -c "T _\?foo$") == 152 ]]
+      [[ $(cat $out/lib/*.js | grep -cx "not an object file") == 150 ]]
+    '';
+  };
 }
