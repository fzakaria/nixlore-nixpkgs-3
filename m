From: "Ambroz Bizjak" <abizjak.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Strip with --strip-unneeded to reduce binary size.
Date: Sun, 07 Jul 2019 23:18:25 +0000
Message-ID: <64427.patch.0c27f2ea033d@nixpkgs.nixlore.dev>
In-Reply-To: <64427@nixpkgs.nixlore.dev>
References: <64427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64427/commits/0c27f2ea033da678585749abff7090cae5212ac2
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index ea0e01843404..c87df7eb4aad 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -308,6 +308,9 @@ let
       targets = extraAttrs.buildTargets or [];
       commands = map buildCommand targets;
     in concatStringsSep "\n" commands;
+
+    # With --strip-unneeded the chrome binary becomes much smaller.
+    stripDebugFlags = ["--strip-unneeded"];
   };
 
 # Remove some extraAttrs we supplied to the base attributes already.
