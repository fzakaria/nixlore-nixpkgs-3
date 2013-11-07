From: "Kim Simmons" <zoomulator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Added milkytracker: Compiles and runs.
Date: Thu, 07 Nov 2013 10:10:43 +0000
Message-ID: <1181.patch.db2075b6d826@nixpkgs.nixlore.dev>
In-Reply-To: <1181@nixpkgs.nixlore.dev>
References: <1181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1181/commits/db2075b6d826bd92d2187d2e641707dccc9ad96a
X-GitHub-Login: Zoomulator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                              | 1 +
 pkgs/applications/audio/milkytracker/default.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 06c71b2b7ac8..25545fae65d5 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -62,4 +62,5 @@
   winden = "Antonio Vargas Gonzalez <windenntw@gmail.com>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zef = "Zef Hemel <zef@zef.me>";
+  zoomulator = "Kim Simmons <zoomulator@gmail.com>";
 }
diff --git a/pkgs/applications/audio/milkytracker/default.nix b/pkgs/applications/audio/milkytracker/default.nix
index 8cbf85306b66..df62fb0ab0da 100644
--- a/pkgs/applications/audio/milkytracker/default.nix
+++ b/pkgs/applications/audio/milkytracker/default.nix
@@ -38,5 +38,7 @@ stdenv.mkDerivation rec {
     description = "Music tracker application, similar to Fasttracker II.";
     homepage = http://milkytracker.org;
     license = stdenv.lib.licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" "i686-linux" ];
+    maintainers = [ maintainers.zoomulator ];
   };
 }
