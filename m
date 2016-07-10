From: "Jookia" <166291@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] spidermonkey: Use GCC 4.9 to build 1.7 to fix ARM bug.
Date: Sun, 10 Jul 2016 23:02:14 +0000
Message-ID: <16850.patch.ae7bc2b7436a@nixpkgs.nixlore.dev>
In-Reply-To: <16850@nixpkgs.nixlore.dev>
References: <16850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16850/commits/ae7bc2b7436a5bff7c4a6976fafb4bea55fdd151
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 5 seems to cause bus errors when using MethodJIT on ARM.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7c8549faf88..e47b8e4bc7fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5895,10 +5895,10 @@ in
 
   spark = callPackage ../applications/networking/cluster/spark { };
 
-  spidermonkey = callPackage ../development/interpreters/spidermonkey { };
+  spidermonkey = callPackage ../development/interpreters/spidermonkey { stdenv = overrideCC stdenv gcc49; };
   spidermonkey_1_8_0rc1 = callPackage ../development/interpreters/spidermonkey/1.8.0-rc1.nix { };
   spidermonkey_185 = callPackage ../development/interpreters/spidermonkey/185-1.0.0.nix { };
-  spidermonkey_17 = callPackage ../development/interpreters/spidermonkey/17.0.nix { };
+  spidermonkey_17 = callPackage ../development/interpreters/spidermonkey/17.0.nix { stdenv = overrideCC stdenv gcc49; };
   spidermonkey_24 = callPackage ../development/interpreters/spidermonkey/24.2.nix { };
   spidermonkey_31 = callPackage ../development/interpreters/spidermonkey/31.5.nix { };
 
