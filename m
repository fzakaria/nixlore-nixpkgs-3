From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] folks: add python-dbusmock to the python environment
Date: Tue, 03 Mar 2020 19:22:26 +0000
Message-ID: <81645.patch.ef71555cfd87@nixpkgs.nixlore.dev>
In-Reply-To: <81645@nixpkgs.nixlore.dev>
References: <81645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81645/commits/ef71555cfd87a6b15f20c3ca0d44a95a8777ff4b
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/folks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/folks/default.nix b/pkgs/development/libraries/folks/default.nix
index 6179ea983e33..042069a015c8 100644
--- a/pkgs/development/libraries/folks/default.nix
+++ b/pkgs/development/libraries/folks/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkgconfig
-    python3
+    (python3.withPackages (p: [p.python-dbusmock]))
     vala
   ];
 
