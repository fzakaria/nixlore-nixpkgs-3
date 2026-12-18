From: "Jules Lamur" <contact@juleslamur.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares-nixos-extensions: check internet only with cache.nixos.org
Date: Fri, 18 Dec 2026 13:47:18 +0000
Message-ID: <604217.patch.caa8d6737d7a@nixpkgs.nixlore.dev>
In-Reply-To: <604217@nixpkgs.nixlore.dev>
References: <604217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604217/commits/caa8d6737d7a2ae0852d52d90ebb0d2f1bae4f01
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some users installing NixOS are behind proxies, firewalls, or even air
gapped and have no access to geoip.kde.org. In that case, the installer
used to lock them out of the next installation step just because they
could not reach this URL.

Patch tested on 26.11 with `127.0.0.1 geoip.kde.org` in `/etc/hosts`.
The timezone selection still works and defaults to `America/New_York`
(the system's timezone).
---
 .../calamares-nixos-extensions/src/config/modules/welcome.conf  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf
index 024e3041e6eb..3b2427e697ed 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf
@@ -5,7 +5,7 @@ requirements:
     requiredStorage: 10
     requiredRam: 3.0
 
-    internetCheckUrl: [ https://geoip.kde.org/v1/calamares, https://cache.nixos.org/ ]
+    internetCheckUrl: [ https://cache.nixos.org/ ]
 
     check:
         - storage
