From: "Kristian Brucaj" <kbrucaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fusee-interface-tk: Renamed executable to drop file extension
Date: Sun, 02 Feb 2020 09:20:58 +0000
Message-ID: <79082.patch.27fd4c95261d@nixpkgs.nixlore.dev>
In-Reply-To: <79082@nixpkgs.nixlore.dev>
References: <79082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79082/commits/27fd4c95261d8d4403ee9ac003df02165d08d3f3
X-GitHub-Login: Flameslice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fusee-interface-tk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/fusee-interface-tk/default.nix b/pkgs/applications/misc/fusee-interface-tk/default.nix
index f186d54ee079..7841bfd07980 100644
--- a/pkgs/applications/misc/fusee-interface-tk/default.nix
+++ b/pkgs/applications/misc/fusee-interface-tk/default.nix
@@ -21,9 +21,9 @@ in stdenv.mkDerivation {
     
     # The program isn't just called app, so I'm renaming it based on the repo name 
     # It also isn't a standard program, so we need to append the shebang to the top
-    echo "#!${pythonEnv.interpreter}" > $out/bin/fusee-launcher-tk.py 
-    cat app.py >> $out/bin/fusee-launcher-tk.py 
-    chmod +x $out/bin/fusee-launcher-tk.py 
+    echo "#!${pythonEnv.interpreter}" > $out/bin/fusee-launcher-tk 
+    cat app.py >> $out/bin/fusee-launcher-tk
+    chmod +x $out/bin/fusee-launcher-tk 
     
 
     # app.py depends on these to run 
