From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixiecore: enable structuredAttrs
Date: Wed, 23 Dec 2026 19:32:30 +0000
Message-ID: <606589.patch.fd71c2bf47f3@nixpkgs.nixlore.dev>
In-Reply-To: <606589@nixpkgs.nixlore.dev>
References: <606589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606589/commits/fd71c2bf47f3b131f6be6a3f9eed24c85ba030d2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixiecore/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pixiecore/package.nix b/pkgs/by-name/pi/pixiecore/package.nix
index 80d1a95bc6cd..9b7311520932 100644
--- a/pkgs/by-name/pi/pixiecore/package.nix
+++ b/pkgs/by-name/pi/pixiecore/package.nix
@@ -58,6 +58,8 @@ buildGoModule rec {
 
   subPackages = [ "cmd/pixiecore" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tool to manage network booting of machines";
     homepage = "https://github.com/danderson/netboot/tree/master/pixiecore";
