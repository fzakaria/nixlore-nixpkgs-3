From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jabref: switch to oraclejre for JavaFX
Date: Fri, 21 Sep 2018 12:03:18 +0000
Message-ID: <47113.patch.36bc3e7b0bbc@nixpkgs.nixlore.dev>
In-Reply-To: <47113@nixpkgs.nixlore.dev>
References: <47113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47113/commits/36bc3e7b0bbcfd2856db461fe0f6a40984e0e6f7
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a0b0956d759..69e6e779d57b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17141,7 +17141,10 @@ with pkgs;
 
   j4-dmenu-desktop = callPackage ../applications/misc/j4-dmenu-desktop { };
 
-  jabref = callPackage ../applications/office/jabref { };
+  # JabRef needs JavaFX, only available in oracle jre.
+  jabref = callPackage ../applications/office/jabref {
+    jre = oraclejre;
+  };
 
   jack_capture = callPackage ../applications/audio/jack-capture { };
 
