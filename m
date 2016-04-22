From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nscd service: run in foreground so we can avoid the ugly postStart hack
Date: Fri, 22 Apr 2016 02:17:40 +0000
Message-ID: <14881.patch.19bb88de818b@nixpkgs.nixlore.dev>
In-Reply-To: <14881@nixpkgs.nixlore.dev>
References: <14881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14881/commits/19bb88de818bda0d38af5f39a59edcd7b06fb5f9
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/nscd.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index d98ef8a306d5..cf7c6c91b708 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -64,9 +64,7 @@ in
         restartTriggers = [ config.environment.etc.hosts.source config.environment.etc."nsswitch.conf".source ];
 
         serviceConfig =
-          { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd -f ${cfgFile}";
-            Type = "forking";
-            PIDFile = "/run/nscd/nscd.pid";
+          { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd -F -f ${cfgFile}";
             Restart = "always";
             ExecReload =
               [ "${pkgs.glibc.bin}/sbin/nscd --invalidate passwd"
@@ -74,16 +72,6 @@ in
                 "${pkgs.glibc.bin}/sbin/nscd --invalidate hosts"
               ];
           };
-
-        # Urgggggh... Nscd forks before opening its socket and writing
-        # its pid. So wait until it's ready.
-        postStart =
-          ''
-            while ! ${pkgs.glibc.bin}/sbin/nscd -g -f ${cfgFile} > /dev/null; do
-              sleep 0.2
-            done
-          '';
       };
-
   };
 }
