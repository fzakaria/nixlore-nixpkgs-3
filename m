From: "Robert Irelan" <rirelan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsonic: add telotortium as maintainer
Date: Wed, 08 Jul 2015 16:20:46 +0000
Message-ID: <8709.patch.f9efcd47a148@nixpkgs.nixlore.dev>
In-Reply-To: <8709@nixpkgs.nixlore.dev>
References: <8709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8709/commits/f9efcd47a1484fc5951372a3e27c09f55217f439
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                    | 1 +
 pkgs/servers/misc/subsonic/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 2aeedbfa9c2b..8e8ae4c4988f 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -228,6 +228,7 @@
   sztupi = "Attila Sztupak <attila.sztupak@gmail.com>";
   tailhook = "Paul Colomiets <paul@colomiets.name>";
   taktoa = "Remy Goldschmidt <taktoa@gmail.com>";
+  telotortium = "Robert Irelan <rirelan@gmail.com>";
   thammers = "Tobias Hammerschmidt <jawr@gmx.de>";
   the-kenny = "Moritz Ulrich <moritz@tarn-vedra.de>";
   theuni = "Christian Theune <ct@flyingcircus.io>";
diff --git a/pkgs/servers/misc/subsonic/default.nix b/pkgs/servers/misc/subsonic/default.nix
index dad32139cbee..4e7ed6712da9 100644
--- a/pkgs/servers/misc/subsonic/default.nix
+++ b/pkgs/servers/misc/subsonic/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     homepage = http://subsonic.org;
     description = "Personal media streamer";
     license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ telotortium ];
   };
 
   phases = ["unpackPhase" "installPhase"];
