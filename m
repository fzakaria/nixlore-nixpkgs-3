From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: Add `*Platform.extensions`
Date: Tue, 12 Sep 2017 19:30:14 +0000
Message-ID: <29282.patch.741839a687b5@nixpkgs.nixlore.dev>
In-Reply-To: <29282@nixpkgs.nixlore.dev>
References: <29282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29282/commits/741839a687b5ecad445dbb7afb87ceeacdde2d6b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used to platform specific library and exectuable extensions. In
the next commit I'll replace a bunch of ad-hoc logic with it.
---
 lib/systems/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index c22c99561969..b5138a5ba712 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -28,6 +28,15 @@ rec {
         else if final.isLinux  then "glibc"
         # TODO(@Ericson2314) think more about other operating systems
         else                        "native/impure";
+      extensions = {
+        sharedLibrary =
+          /**/ if final.isDarwin  then ".dylib"
+          else if final.isWindows then ".dll"
+          else                         ".so";
+        executable =
+          /**/ if final.isWindows then ".exe"
+          else                         "";
+      };
     } // mapAttrs (n: v: v final.parsed) inspect.predicates
       // args;
   in final;
