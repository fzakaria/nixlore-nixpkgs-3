From: "Jonathan Queiroz" <dev@johnjq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock-fancy: unstable-2017-12-14 -> unstable-2018-08-27
Date: Sat, 06 Oct 2018 15:28:35 +0000
Message-ID: <47974.patch.c6eb2abd07ad@nixpkgs.nixlore.dev>
In-Reply-To: <47974@nixpkgs.nixlore.dev>
References: <47974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47974/commits/c6eb2abd07ade4e48f6b1d9f76ecb7efdca93d47
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/lock-fancy.nix         | 50 ++++++++++---------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
index e28a9cf75be8..f2c63037c38f 100644
--- a/pkgs/applications/window-managers/i3/lock-fancy.nix
+++ b/pkgs/applications/window-managers/i3/lock-fancy.nix
@@ -1,39 +1,43 @@
-{ stdenv, fetchFromGitHub, coreutils, scrot, imagemagick, gawk
-, i3lock-color, getopt, fontconfig
+{ stdenv, fetchFromGitHub, makeWrapper
+, coreutils, scrot, imagemagick, gawk, i3lock-color, getopt, fontconfig
 }:
 
 stdenv.mkDerivation rec {
-  rev = "3734fba160166006521e513f5734eb76ac6aa48f";
-  name = "i3lock-fancy-unstable-2017-12-14_rev${builtins.substring 0 7 rev}";
+  name = "i3lock-fancy-unstable-${version}";
+  version = "2018-08-27";
+
   src = fetchFromGitHub {
     owner = "meskarune";
     repo = "i3lock-fancy";
-    inherit rev;
-    sha256 = "1bg4xds2hmbq8rp6azbdqvgp1aaq5y1bp05cfwqqm6y3sjw7ywzl";
+    rev = "f2e9bdd1d27e761f0dca75b89329865545351d70";
+    sha256 = "14h0364xbv60shypxyp62ldx0v4bc47zhybiaxlpb9db934rxg8b";
   };
+
+  nativeBuildInputs = [ makeWrapper ];
+
   patchPhase = ''
-    sed -i -e "s|(mktemp)|(${coreutils}/bin/mktemp)|" lock
-    sed -i -e "s|'rm -f |'${coreutils}/bin/rm -f |" lock
-    sed -i -e "s|scrot -z |${scrot}/bin/scrot -z |" lock
-    sed -i -e "s|convert |${imagemagick.out}/bin/convert |" lock
-    sed -i -e "s|awk -F|${gawk}/bin/awk -F|" lock
-    sed -i -e "s| awk | ${gawk}/bin/awk |" lock
-    sed -i -e "s|i3lock -i |${i3lock-color}/bin/i3lock-color -i |" lock
-    sed -i -e 's|icon="$scriptpath/icons/lockdark.png"|icon="'$out'/share/i3lock-fancy/icons/lockdark.png"|' lock
-    sed -i -e 's|icon="$scriptpath/icons/lock.png"|icon="'$out'/share/i3lock-fancy/icons/lock.png"|' lock
-    sed -i -e "s|getopt |${getopt}/bin/getopt |" lock
-    sed -i -e "s|fc-match |${fontconfig.bin}/bin/fc-match |" lock
-    sed -i -e "s|shot=(import -window root)|shot=(${scrot}/bin/scrot -z)|" lock
+    substituteInPlace i3lock-fancy --replace "i3lock -i" "i3lock-color -i"
+    substituteInPlace i3lock-fancy --replace "shot=(import -window root)" "shot=(scrot -z)"
+    substituteInPlace i3lock-fancy --replace "/usr/share/i3lock-fancy/icons/" "$out/share/i3lock-fancy/icons/"
   '';
+
+  dontBuild = true;
+
   installPhase = ''
-    mkdir -p $out/bin $out/share/i3lock-fancy/icons
-    cp lock $out/bin/i3lock-fancy
-    cp icons/lock*.png $out/share/i3lock-fancy/icons
+    install -Dm755 i3lock-fancy          -t "$out/bin"
+    install -Dm644 icons/*               -t "$out/share/i3lock-fancy/icons"
+    install -Dm644 doc/i3lock-fancy.1    -t "$out/share/man/man1"
+    install -Dm644 LICENSE               -t "$out/share/licenses/i3lock-fancy"
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/i3lock-fancy" --prefix PATH : ${stdenv.lib.makeBinPath [coreutils scrot imagemagick gawk i3lock-color getopt fontconfig]}
   '';
+
   meta = with stdenv.lib; {
-    description = "i3lock is a bash script that takes a screenshot of the desktop, blurs the background and adds a lock icon and text.";
+    description = "A bash script that takes a screenshot of the desktop, blurs the background and adds a lock icon and text";
     homepage = https://github.com/meskarune/i3lock-fancy;
-    maintainers = with maintainers; [ garbas ];
+    maintainers = with maintainers; [ garbas jqueiroz ];
     license = licenses.mit;
     platforms = platforms.linux;
   };
