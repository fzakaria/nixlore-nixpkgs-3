From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Switch platform to x86_64-linux only.
Date: Sun, 19 Jan 2020 07:52:21 +0000
Message-ID: <78008.patch.583f18ea4aa4@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008/commits/583f18ea4aa4c58f8b2d7638cf0de9e1e7092332
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 4a4bae268582..06ad28fe1185 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.tailscale.com";
     description = "A mesh VPN that makes it easy to connect your devices, wherever they are";
     license = licenses.unfree;
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ danderson ];
   };
 }
