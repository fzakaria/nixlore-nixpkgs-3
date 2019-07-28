From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Use a different hook for GNU strictness touch commands
Date: Sun, 28 Jul 2019 06:18:04 +0000
Message-ID: <65492.patch.22fe3fa48b12@nixpkgs.nixlore.dev>
In-Reply-To: <65492@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492/commits/22fe3fa48b12b5aea5a3503935a74bcce4c9dbb2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/castget/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
index 6d26af72ca64..21f1e555a291 100644
--- a/pkgs/applications/networking/feedreaders/castget/default.nix
+++ b/pkgs/applications/networking/feedreaders/castget/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     sha256 = "1pfrjmsikv35cc0praxgim26zq4r7dfp1pkn6n9fz3fm73gxylyv";
   };
   # Otherwise, the autoreconfHook fails since Makefile.am requires it
-  prePatch = ''
+  preAutoreconf = ''
     touch NEWS
     touch README
     touch ChangeLog
