From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardened: assert incompatibility with nix.useSandbox
Date: Mon, 15 Oct 2018 00:07:31 +0000
Message-ID: <48440.patch.968115276551@nixpkgs.nixlore.dev>
In-Reply-To: <48440@nixpkgs.nixlore.dev>
References: <48440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48440/commits/9681152765514b1fa70f0d5e2ab14018305b4bed
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Promoting this to a build error is a little better than ENOSPEC failures at
runtime.
---
 nixos/modules/profiles/hardened.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 38c5a42ba6fb..71fa16947c51 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -1,7 +1,7 @@
 # A profile with most (vanilla) hardening options enabled by default,
 # potentially at the cost of features and performance.
 
-{ lib, pkgs, ... }:
+{ lib, config, pkgs, ... }:
 
 with lib;
 
@@ -86,4 +86,10 @@ with lib;
   #
   # The value is taken from the KSPP recommendations (Debian uses 4096).
   boot.kernel.sysctl."vm.mmap_min_addr" = mkDefault 65536;
+
+  assertions = [
+    { assertion = config.nix.useSandbox -> config.boot.kernel.sysctl."user.max_user_namespaces" > 0;
+      message = ''`nix.useSandbox` requires user namespaces; please set `boot.kernel.sysctl."user.max_user_namespaces" to a suitable value, or disable Nix sandbox builds.'';
+    }
+  ];
 }
