From: "Jules Lamur" <contact@juleslamur.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares-nixos-extensions: do not require internet
Date: Fri, 18 Dec 2026 13:47:18 +0000
Message-ID: <604217.patch.4dcc80636fc1@nixpkgs.nixlore.dev>
In-Reply-To: <604217@nixpkgs.nixlore.dev>
References: <604217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604217/commits/4dcc80636fc11693c97cc14111528b8f4ccf47af
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installer checks internet availability by querying
https://geoip.kde.org and https://cache.nixos.org.

Some users installing NixOS are behind proxies, firewalls, or even air
gapped and have no access to https://geoip.kde.org. In that case, the
installer used to lock them out of the next installation step just
because they could not reach this URL.

This commit makes the internet step not required. Calamares still shows
a warning if it detects that internet is not available but lets the
user continue the installation.

Patch tested on 26.11 with a
`installation-cd-graphical-calamares-gnome.nix` ISO in a VM without network.
The timezone selection still works and defaults to `America/New_York`
(the system's timezone).
---
 .../calamares-nixos-extensions/src/config/modules/welcome.conf   | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf
index 024e3041e6eb..7019ad2db2f4 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/welcome.conf
@@ -17,4 +17,3 @@ requirements:
     required:
         - storage
         - ram
-        - internet
