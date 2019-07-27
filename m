From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Always use lib.optionals
Date: Sat, 27 Jul 2019 20:22:15 +0000
Message-ID: <65480.patch.5c122b7b153c@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/5c122b7b153cee8fdd971b3683d5c3490fd3c14a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 920a16db249e..b62ef909cea5 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -19,8 +19,8 @@ mkDerivation rec {
   };
 
   buildInputs = [ qtbase cpp-utilities qtutilities webviewProvider jsProvider ] 
-    ++ lib.optional enableKioPluginSupport kio
-    ++ lib.optional enablePlasmoidSupport [ extra-cmake-modules plasma-framework ]
+    ++ lib.optionals enableKioPluginSupport [ kio ]
+    ++ lib.optionals enablePlasmoidSupport [ extra-cmake-modules plasma-framework ]
   ;
 
   nativeBuildInputs = [ cmake qttools ];
