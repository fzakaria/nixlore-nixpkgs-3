From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdispatch: update to 10.12.6
Date: Fri, 17 May 2019 03:01:48 +0000
Message-ID: <61613.patch.f3271075cc54@nixpkgs.nixlore.dev>
In-Reply-To: <61613@nixpkgs.nixlore.dev>
References: <61613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61613/commits/f3271075cc54bdef777a85e2913333b7e3d6b63b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:crossed_fingers: Fixes #61596
---
 .../os-specific/darwin/apple-source-releases/default.nix | 3 ++-
 .../darwin/apple-source-releases/libdispatch/default.nix | 9 ++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index d5094e1f91e4..6887c9cb9463 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -28,6 +28,7 @@ let
       dtrace        = "209.50.12";
       libpthread    = "218.60.3";
       hfs           = "366.70.1";
+      libdispatch   = "703.50.37";
     };
     "osx-10.11.6" = {
       PowerManagement = "572.50.1";
@@ -219,7 +220,7 @@ let
       Libc_old        = applePackage "Libc/825_40_1.nix" "osx-10.8.5"      "0xsx1im52gwlmcrv4lnhhhn9dyk5ci6g27k6yvibn9vj8fzjxwcf" {};
     };
     libclosure      = applePackage "libclosure"        "osx-10.11.6"     "1zqy1zvra46cmqv6vsf1mcsz3a76r9bky145phfwh4ab6y15vjpq" {};
-    libdispatch     = applePackage "libdispatch"       "osx-10.10.5"     "0jsfbzp87lwk9snlby0hd4zvj7j894p5q3cw0wdx9ny1mcp3kdcj" {};
+    libdispatch     = applePackage "libdispatch"       "osx-10.12.6"     "0h7cl6m167qvklfx5h8c3vzmp9k2dpkgh4i6h7wdmgr37wrkibvv" {};
     libiconv        = applePackage "libiconv"          "osx-10.12.6"     "1gg5h6z8sk851bhv87vyxzs54jmqz6lh57ny8j4s51j7srja0nly" {};
     Libinfo         = applePackage "Libinfo"           "osx-10.11.6"     "0qjgkd4y8sjvwjzv5wwyzkb61pg8wwg95bkp721dgzv119dqhr8x" {};
     Libm            = applePackage "Libm"              "osx-10.7.4"      "02sd82ig2jvvyyfschmb4gpz6psnizri8sh6i982v341x6y4ysl7" {};
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix
index 46e9e592ddc6..1654ff9b2441 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/default.nix
@@ -6,11 +6,10 @@ appleDerivation {
   installPhase = ''
     mkdir -p $out/include/dispatch $out/include/os
 
-    # Move these headers so CF can find <os/voucher_private.h>
-    mv private/voucher*.h  $out/include/os
-    cp -r private/*.h  $out/include/dispatch
+    cp os/voucher*.h  $out/include/os
+    cp private/*.h  $out/include/dispatch
 
-    cp -r dispatch/*.h $out/include/dispatch
-    cp -r os/object*.h  $out/include/os
+    cp dispatch/*.h $out/include/dispatch
+    cp os/object*.h  $out/include/os
   '';
 }
