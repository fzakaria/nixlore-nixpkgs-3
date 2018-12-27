From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] frogatto: add meta to data
Date: Thu, 27 Dec 2018 20:45:28 +0000
Message-ID: <52989.patch.8b1bd7324439@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/8b1bd73244395511812d11f234083cf8ef08d87a
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/data.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/games/frogatto/data.nix b/pkgs/games/frogatto/data.nix
index 273e8ef35cfb..ec2cb9416661 100644
--- a/pkgs/games/frogatto/data.nix
+++ b/pkgs/games/frogatto/data.nix
@@ -16,4 +16,11 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/frogatto/modules
     cp -ar . $out/share/frogatto/modules/frogatto
   '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/frogatto/frogatto;
+    description = "Data files to the frogatto game";
+    license = with licenses; [ cc-by-30 unfree ];
+    maintainers = with maintainers; [ astro ];
+  };
 }
