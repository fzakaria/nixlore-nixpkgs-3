From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginx: Add test for non-ascii config elements
Date: Wed, 14 Feb 2018 22:21:32 +0000
Message-ID: <34985.patch.f564a6e6ede5@nixpkgs.nixlore.dev>
In-Reply-To: <34985@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985/commits/f564a6e6ede554eff599f6f3ae17c81b0a0aca46
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 7f7bc0f0b4fe..e38f4bc8fe3a 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -1,6 +1,8 @@
 # verifies:
 #   1. nginx generates config file with shared http context definitions above
 #      generated virtual hosts config.
+#
+#   2. nginx runs with a config file that contains non-ascii letters.
 
 import ./make-test.nix ({ pkgs, ...} : {
   name = "nginx";
@@ -28,6 +30,8 @@ import ./make-test.nix ({ pkgs, ...} : {
         services.nginx.virtualHosts."0.my.test" = {
           extraConfig = ''
             access_log syslog:server=unix:/dev/log,facility=user,tag=mytag,severity=info ceeformat;
+            # This comment is lifted from bug #22883:
+            # Statusseite für Monitoring freigeben
           '';
         };
       };
