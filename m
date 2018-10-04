From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:25 +0000
Message-ID: <47856.patch.399c3d6ae951@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/399c3d6ae95117f55120b4e3b51286fbba29004f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nss-mdns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/nss-mdns/default.nix b/pkgs/tools/networking/nss-mdns/default.nix
index 9f83949e8de0..74bec80bbd9f 100644
--- a/pkgs/tools/networking/nss-mdns/default.nix
+++ b/pkgs/tools/networking/nss-mdns/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     [ # Try to use the Avahi daemon before resolving on our own.
       "--enable-avahi"
 
-      # Connect to the daemon at `/var/run/avahi-daemon/socket'.
+      # Connect to the daemon at `/run/avahi-daemon/socket'.
       "--localstatedir=/var"
     ];
 
