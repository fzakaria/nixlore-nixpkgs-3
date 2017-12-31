From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] rigsofrods: fix build
Date: Sun, 31 Dec 2017 01:59:28 +0000
Message-ID: <33225.patch.6190ebbe93d4@nixpkgs.nixlore.dev>
In-Reply-To: <33225@nixpkgs.nixlore.dev>
References: <33225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33225/commits/6190ebbe93d455d548965a9ec8548dddfd22d57d
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7575635da867..519ad2305815 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18374,6 +18374,9 @@ with pkgs;
   rigsofrods = callPackage ../games/rigsofrods {
     angelscript = angelscript_2_22;
     ogre = ogre1_9;
+    ogrepaged = ogrepaged.override {
+      ogre = ogre1_9;
+    };
     mygui = mygui.override {
       withOgre = true;
     };
