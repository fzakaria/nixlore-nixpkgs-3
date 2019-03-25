From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup!
Date: Mon, 25 Mar 2019 01:02:57 +0000
Message-ID: <58232.patch.0ed49bb48e43@nixpkgs.nixlore.dev>
In-Reply-To: <58232@nixpkgs.nixlore.dev>
References: <58232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232/commits/0ed49bb48e43558fddbe078454b6855755373a3a
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jadx-bin/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/jadx-bin/default.nix b/pkgs/tools/security/jadx-bin/default.nix
index 88c5010532ba..44923328873e 100644
--- a/pkgs/tools/security/jadx-bin/default.nix
+++ b/pkgs/tools/security/jadx-bin/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   };
 
   src = fetchurl {
-    url    = "https://github.com/skylot/jadx/archive/v${version}/jadx-${version}.zip";
+    url = "https://github.com/skylot/jadx/releases/download/v${version}/jadx-${version}.zip";
     sha256 = "00yi5gfnz0zxkc4v405w5b8sg0x4xb2q5cai0v1gz2yzd7q9vx6j";
   };
 
@@ -31,13 +31,12 @@ stdenv.mkDerivation rec {
 
   unpackCmd = "unzip -d jadx-${version} $curSrc"; # This would otherwise create multiple directories
 
-
   installPhase = ''
     mkdir -p $out/bin $out/lib
     cp lib/*.jar $out/lib
     cp bin/jadx bin/jadx-gui $out/bin
     wrapProgram $out/bin/jadx-gui --set JAVA_HOME ${jre.home}
     wrapProgram $out/bin/jadx --set JAVA_HOME ${jre.home}
-    install -Dm644 "${desktopItem}/share/applications/"* -t "$out/share/applications/"
+    install -Dm644 "$desktopItem/share/applications/"* -t "$out/share/applications/"
   '';
 }
