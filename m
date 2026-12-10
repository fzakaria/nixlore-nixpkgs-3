From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/webdav: remove the nginx config that gixy dislikes
Date: Thu, 10 Dec 2026 01:43:34 +0000
Message-ID: <600119.patch.e7b8433804e0@nixpkgs.nixlore.dev>
In-Reply-To: <600119@nixpkgs.nixlore.dev>
References: <600119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600119/commits/e7b8433804e06f548d48f9f85947dd6c70b51953
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

¯\_(ツ)_/¯
---
 nixos/tests/webdav.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/nixos/tests/webdav.nix b/nixos/tests/webdav.nix
index d9ca8a12fdf6..4754e4cd1086 100644
--- a/nixos/tests/webdav.nix
+++ b/nixos/tests/webdav.nix
@@ -75,19 +75,6 @@ in
         sslCertificate = snakeoil.${domain}.cert;
         sslCertificateKey = snakeoil.${domain}.key;
         locations."/".proxyPass = "http://127.0.0.1:${toString config.services.webdav.settings.port}";
-
-        # https://github.com/hacdias/webdav#nginx-configuration-example
-        locations."/".extraConfig = ''
-          # Ensure COPY and MOVE commands work by rewriting the Destination header to
-          # contain only the path, e.g. /test.txt. Note that the captured group already
-          # includes the leading slash: adding another one would produce a Destination
-          # such as //test.txt, which is parsed as a host name and rejected.
-          set $dest $http_destination;
-          if ($http_destination ~ "^https?://[^/]+(?<path>/.*)$") {
-            set $dest $path;
-          }
-          proxy_set_header Destination $dest;
-        '';
       };
     };
 
