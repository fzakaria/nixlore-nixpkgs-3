From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fixed: offline user guide
Date: Wed, 09 Jan 2019 22:30:24 +0000
Message-ID: <53717.patch.c989635444c9@nixpkgs.nixlore.dev>
In-Reply-To: <53717@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717/commits/c989635444c99456d7e64aa04bd44bf8cb799084
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../soulseek/nicotine-plus/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index 32456c79ddb1..2a046a0bd2a9 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -35,7 +35,17 @@ python27Packages.buildPythonApplication rec {
          }));
      }));
 
-  postFixup = "mv $out/bin/nicotine $out/bin/nicotine-plus";
+  # Insert real docs directory.
+  # os.getcwd() is not needed
+  patchPhase = ''
+    sed -e 's|paths.append(os.getcwd())|paths.append("'"$out"/doc'")|' -i ./pynicotine/gtkgui/frame.py
+  '';
+
+  postFixup = ''
+    mkdir -p $out/doc/
+    mv ./doc/NicotinePlusGuide $out/doc/
+    mv $out/bin/nicotine $out/bin/nicotine-plus
+  '';
 
   meta = {
     description = "A graphical client for the SoulSeek peer-to-peer system";
@@ -45,8 +55,3 @@ python27Packages.buildPythonApplication rec {
     platforms = platforms.unix;
   };
 }
-
-# Known problems:
-#
-# - Offline guide does not work because of hardcoded path.
-#   see pynicotine/gtkgui/frame.py
