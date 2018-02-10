From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] racket-minimal: Add aarch64-linux to meta.platforms
Date: Sat, 10 Feb 2018 05:35:20 +0000
Message-ID: <34801.patch.a4763e1fd20c@nixpkgs.nixlore.dev>
In-Reply-To: <34801@nixpkgs.nixlore.dev>
References: <34801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34801/commits/a4763e1fd20c906475530cec669d8b37d5c3fec6
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move description and longDescription to meta -- they were accidentally
in the parent set.
---
 pkgs/development/interpreters/racket/minimal.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index 6f9549dc426b..6bac9a0f3414 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -8,10 +8,12 @@ racket.overrideAttrs (oldAttrs: rec {
     sha256 = "0c565jy2y3gjl5lncd5adjsrj8c24p4i062kphv26ni5q1nn5ip5";
   };
 
-  description = "Racket without bundled packages, such as Dr. Racket.";
-  longDescription = ''The essential package racket-libs is included,
-    as well as libraries that live in collections. In particular, raco
-    and the pkg library are still bundled.
-  '';
-
+  meta = oldAttrs.meta // {
+    description = "Racket without bundled packages, such as Dr. Racket.";
+    longDescription = ''The essential package racket-libs is included,
+      as well as libraries that live in collections. In particular, raco
+      and the pkg library are still bundled.
+    '';
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
 })
