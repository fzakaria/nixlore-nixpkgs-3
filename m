From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cantata: build with vlc_qt5
Date: Mon, 16 Apr 2018 22:23:33 +0000
Message-ID: <39020.patch.83e77b1b68f1@nixpkgs.nixlore.dev>
In-Reply-To: <39020@nixpkgs.nixlore.dev>
References: <39020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39020/commits/83e77b1b68f11dc41a5d8e8b8fe8b17f1749609e
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cab2a1488e7c..f1b51f52b94c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1542,7 +1542,7 @@ with pkgs;
   davix = callPackage ../tools/networking/davix { };
 
   cantata = libsForQt5.callPackage ../applications/audio/cantata {
-    inherit vlc;
+    vlc = vlc_qt5;
     ffmpeg = ffmpeg_2;
   };
 
