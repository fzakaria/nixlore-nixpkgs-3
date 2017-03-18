From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] Mark slimserver as unfree
Date: Sat, 18 Mar 2017 12:10:15 +0000
Message-ID: <24008.patch.b0e518c6e5c9@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/b0e518c6e5c969f42a69f5ef0616ace3271948e9
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index bef552944247..ede8cf317ac5 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -89,8 +89,9 @@ buildPerlPackage rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/Logitech/slimserver;
     description = "Server for Logitech Squeezebox players. This server is also called Logitech Media Server";
-    # TODO: not all source code is under gpl2!
-    license = licenses.gpl2;
+    # the firmware is not under a free license!
+    # https://github.com/Logitech/slimserver/blob/public/7.9/License.txt
+    license = licenses.unfree;
     maintainers = [ maintainers.phile314 ];
     platforms = platforms.linux;
   };
