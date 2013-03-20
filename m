From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dunst: Add meta.platforms.
Date: Wed, 20 Mar 2013 20:36:27 +0000
Message-ID: <398.patch.c4ffd2cac967@nixpkgs.nixlore.dev>
In-Reply-To: <398@nixpkgs.nixlore.dev>
References: <398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398/commits/c4ffd2cac967d716bef256e17800da542b24f7d6
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/misc/dunst/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
index 466aa2071e9a..457f20b4d441 100644
--- a/pkgs/applications/misc/dunst/default.nix
+++ b/pkgs/applications/misc/dunst/default.nix
@@ -27,5 +27,7 @@ stdenv.mkDerivation rec {
     description = "lightweight and customizable notification daemon";
     homepage = http://www.knopwob.org/dunst/;
     license = stdenv.lib.licenses.bsd3;
+    # NOTE: 'unix' or even 'all' COULD work too, I'm not sure
+    platforms = stdenv.lib.platforms.linux;
   };
 }
