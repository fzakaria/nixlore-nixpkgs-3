From: "Raitis Veinbahs" <veinbahs+nixpkgs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofimoji: bump to unstable-2020-01-12
Date: Mon, 20 Jan 2020 15:14:46 +0000
Message-ID: <78110.patch.6c949fd4d456@nixpkgs.nixlore.dev>
In-Reply-To: <78110@nixpkgs.nixlore.dev>
References: <78110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78110/commits/6c949fd4d4563b6a2d9363311cdb921c6d870a19
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofimoji/default.nix | 27 +++++++++++----------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
index 1ef85a617e12..389264018a78 100644
--- a/pkgs/applications/misc/rofimoji/default.nix
+++ b/pkgs/applications/misc/rofimoji/default.nix
@@ -3,34 +3,35 @@
 
 stdenv.mkDerivation rec {
   pname = "rofimoji";
-  version = "unstable-2017-10-31";
+  version = "unstable-2020-01-12";
 
   src = fetchFromGitHub {
     owner = "fdw";
     repo = "rofimoji";
-    rev = "8c2278b29b0f982936027022cab37e67d0811144";
-    sha256 = "18h901i1pqs3n4y3pl3aj5n0j694xlwrxrk742qy0mggh9r4djnc";
+    rev = "f211333bf90006c8742559a273e5eda26cf437ef";
+    sha256 = "1msx4clnrp9lzp0ap8rsdhhacynhfbi797vpjp93jj62sb08ahnc";
   };
 
   dontBuild = true;
 
-  buildInputs = [ python3 ];
-
-  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    makeWrapper
+    (python3.withPackages (pkgs: with pkgs; [
+      ConfigArgParse
+      pyxdg
+    ]))
+  ];
 
   installPhase = ''
-    install -vD rofimoji.py $out/bin/rofimoji
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/rofimoji \
-      --prefix PATH : ${lib.makeBinPath [ xdotool xsel ]}
+    cp . -R $out
+    makeWrapper $out/src/picker/rofimoji.py $out/bin/rofimoji \
+      --prefix PATH : ${lib.makeBinPath [ xdotool xsel rofi ]}
   '';
 
   meta = with stdenv.lib; {
     homepage = https://github.com/fdw/rofimoji;
     description = "A simple emoji picker for rofi";
     license = licenses.mit;
-    maintainers = with maintainers; [ wedens ];
+    maintainers = with maintainers; [ siers ];
   };
 }
