From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: enable jobs for some of the darwin only packages
Date: Fri, 19 May 2017 20:10:08 +0000
Message-ID: <25930.patch.1e5cb7e438c1@nixpkgs.nixlore.dev>
In-Reply-To: <25930@nixpkgs.nixlore.dev>
References: <25930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25930/commits/1e5cb7e438c1ad26356b6fb0c956316b1a0827f0
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the way packagePlatforms and the fact that it's not possible to
access drv.meta of a 'broken' package all of the darwin only packages
are filtered out of the job in release.nix.
---
 pkgs/top-level/release.nix | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 3931a3fe73ed..4bd015ac6310 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -100,7 +100,7 @@ let
           # Test a full stdenv bootstrap from the bootstrap tools definition
           inherit (bootstrap.test-pkgs) stdenv;
         };
-    }) // (mapTestOn ((packagePlatforms pkgs) // rec {
+    }) // (mapTestOn ((packagePlatforms pkgs) // {
       haskell.compiler = packagePlatforms pkgs.haskell.compiler;
       haskellPackages = packagePlatforms pkgs.haskellPackages;
 
@@ -122,6 +122,39 @@ let
         pandas = unix;
         scikitlearn = unix;
       };
+
+      # Enable darwin only packages, see https://github.com/NixOS/nixpkgs/issues/25200
+      darwin = {
+        adv_cmds = darwin;
+        basic_cmds = darwin;
+        binutils = darwin;
+        bootstrap_cmds = darwin;
+        cctools = darwin;
+        configd = darwin;
+        developer_cmds = darwin;
+        libiconv = darwin;
+        libobjc = darwin;
+        libresolv = darwin;
+        libunwind = darwin;
+        network_cmds = darwin;
+        ps = darwin;
+        shell_cmds = darwin;
+      };
+      contacts = darwin;
+      emacsMacport = darwin;
+      gtk-mac-bundler = darwin;
+      gtk-mac-integration = darwin;
+      gtk-mac-integration-gtk3 = darwin;
+      iterm2 = darwin;
+      khd = darwin;
+      kwm = darwin;
+      macvim = darwin;
+      pinentry_mac = darwin;
+      quartz-wm = darwin;
+      reattach-to-user-namespace = darwin;
+      terminal-notifier = darwin;
+      xhyve = darwin;
+      xquartz = darwin;
     } ));
 
 in jobs
