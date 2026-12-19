From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: switch qobuz feature to use md5 via ffmpeg, enabling libgcrypt removal
Date: Sat, 19 Dec 2026 12:06:49 +0000
Message-ID: <604620.patch.bf4b5fe1319a@nixpkgs.nixlore.dev>
In-Reply-To: <604620@nixpkgs.nixlore.dev>
References: <604620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604620/commits/bf4b5fe1319a0d5d40a8cdfdd5e6fce03c85797f
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
index 3e6b26ddedbe..8730d420f156 100644
--- a/pkgs/by-name/mp/mpd/package.nix
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -49,7 +49,6 @@
   avahi,
   dbus,
   pcre2,
-  libgcrypt,
   expat,
   nlohmann_json,
   zlib,
@@ -123,7 +122,7 @@ let
     # Commercial services
     qobuz = [
       curl
-      libgcrypt
+      ffmpeg
       nlohmann_json
     ];
     # Client support
