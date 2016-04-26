From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] Reviewed our kernel config, brought in 3 options that were relevant.
Date: Tue, 26 Apr 2016 09:01:46 +0000
Message-ID: <14995.patch.215e716d2e89@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/215e716d2e89c0aa590535ad94f92ec8a3d1ad77
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rest of the kernel is a typical “christmas tree” and should work
fine. All other options from our side where only done to reduce kernel
build time, which isn’t necessary here.
---
 nixos/modules/flyingcircus/packages/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/flyingcircus/packages/default.nix b/nixos/modules/flyingcircus/packages/default.nix
index f4c5d53e3169..def2578dac75 100644
--- a/nixos/modules/flyingcircus/packages/default.nix
+++ b/nixos/modules/flyingcircus/packages/default.nix
@@ -17,5 +17,16 @@
     sensu = pkgs.callPackage ./sensu { };
     uchiwa = pkgs.callPackage ./uchiwa { };
 
+    stdenv = pkgs.stdenv // {
+      platform = pkgs.stdenv.platform // {
+        kernelExtraConfig =
+        ''
+        DEBUG_INFO y
+        LATENCYTOP y
+        SCHEDSTATS y
+        '';
+      };
+    };
+
   };
 }
