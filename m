From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factorio: Disable automatic updates
Date: Mon, 20 Jun 2016 19:17:56 +0000
Message-ID: <16369.patch.7a37c1b6c3bc@nixpkgs.nixlore.dev>
In-Reply-To: <16369@nixpkgs.nixlore.dev>
References: <16369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16369/commits/7a37c1b6c3bcd9265a3c495936b41eb3b32450ff
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 067c496c916b..1447fed2a82e 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -38,6 +38,8 @@ let
     use-system-read-write-data-directories=false
     [path]
     read-data=$out/share/factorio/data/
+    [other]
+    check_updates=false
   '';
 
   updateConfigSh = ''
