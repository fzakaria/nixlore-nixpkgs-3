From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/80] Use exec for lighttpd
Date: Thu, 23 May 2019 20:54:57 +0000
Message-ID: <61972.patch.1d4229c230d0@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/1d4229c230d0f783a9962359bd6ea7e7179712a9
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/lighttpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/lighttpd/default.nix b/nixos/modules/services/web-servers/lighttpd/default.nix
index 26cd03b0f64b..022463307e90 100644
--- a/nixos/modules/services/web-servers/lighttpd/default.nix
+++ b/nixos/modules/services/web-servers/lighttpd/default.nix
@@ -259,7 +259,7 @@ in
       requires = [ "network" ];
       logging = { enable = true; redirectStderr = true; };
       script = ''
-        ${pkgs.lighttpd}/sbin/lighttpd -D -f ${configFile}
+        exec ${pkgs.lighttpd}/sbin/lighttpd -D -f ${configFile}
       '';
     };
 
