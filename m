From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kresd: Support setting the amount of threads
Date: Sat, 26 Oct 2019 10:06:43 +0000
Message-ID: <72014.patch.0ef9e9513799@nixpkgs.nixlore.dev>
In-Reply-To: <72014@nixpkgs.nixlore.dev>
References: <72014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72014/commits/0ef9e951379973f886599393634c82cb4accbaf7
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kresd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index fc516c01230a..7da3ef82dd6a 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -55,6 +55,11 @@ in
         For detailed syntax see ListenStream in man systemd.socket.
       '';
     };
+    threads = mkOption {
+      type = types.ints.unsigned;
+      default = 1;
+      description = "Amount of threads to start";
+    };
     # TODO: perhaps options for more common stuff like cache size or forwarding
   };
 
@@ -127,7 +132,7 @@ in
 
       # Trust anchor goes from dns-root-data by default.
       script = ''
-        exec '${package}/bin/kresd' --config '${configFile}' --forks=1
+        exec '${package}/bin/kresd' --config '${configFile}' --forks=${toString cfg.threads}
       '';
 
       requires = [ "kresd.socket" ];
