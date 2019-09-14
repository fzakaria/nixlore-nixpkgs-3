From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey-1.8.5: revert to gcc7
Date: Sat, 14 Sep 2019 04:50:17 +0000
Message-ID: <68765.patch.975378f40c37@nixpkgs.nixlore.dev>
In-Reply-To: <68765@nixpkgs.nixlore.dev>
References: <68765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68765/commits/975378f40c379316f6a58f56cc6ae5f842c77eff
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When compiling with gcc >= 8.3, a number of errrors about a number of
`asm volatile` declarations are thrown.  Rather than modifying the
source to remove the superfluous volatile declaration (as suggested in
https://wiki.gentoo.org/wiki/Gcc_9_porting_notes/asm_volatile), just
continue to compile with gcc7.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44274ce08a42..eae1c6674148 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8957,7 +8957,9 @@ in
   spark = spark_24;
   spark_24 = callPackage ../applications/networking/cluster/spark { version = "2.4.3"; };
 
-  spidermonkey_1_8_5 = callPackage ../development/interpreters/spidermonkey/1.8.5.nix { };
+  spidermonkey_1_8_5 = callPackage ../development/interpreters/spidermonkey/1.8.5.nix {
+    stdenv = gcc7Stdenv;
+  };
   spidermonkey_38 = callPackage ../development/interpreters/spidermonkey/38.nix ({
     inherit (darwin) libobjc;
   } // (stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
