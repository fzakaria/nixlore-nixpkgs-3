From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Mention reason for touch in prePatch
Date: Sun, 28 Jul 2019 06:18:02 +0000
Message-ID: <65492.patch.68127b90da4c@nixpkgs.nixlore.dev>
In-Reply-To: <65492@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492/commits/68127b90da4c745ed0519b27a4b61231fcf3df3d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/castget/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
index 1897abebec43..71e69edfdb4b 100644
--- a/pkgs/applications/networking/feedreaders/castget/default.nix
+++ b/pkgs/applications/networking/feedreaders/castget/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
     rev = "rel_${lib.replaceStrings ["."] ["_"] version}";
     sha256 = "1pfrjmsikv35cc0praxgim26zq4r7dfp1pkn6n9fz3fm73gxylyv";
   };
+  # Otherwise, the autoreconfHook fails since Makefile.am requires it
   prePatch = ''
     touch NEWS
     touch README
