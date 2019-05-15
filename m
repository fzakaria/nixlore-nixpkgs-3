From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] adom: Rewrite derivation, add ascii-only variant
Date: Wed, 15 May 2019 14:55:34 +0000
Message-ID: <61543.patch.85c544f2114e@nixpkgs.nixlore.dev>
In-Reply-To: <61543@nixpkgs.nixlore.dev>
References: <61543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61543/commits/85c544f2114e73eeff3ae2295b9ad33e12b04a34
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/adom/default.nix     | 122 +++++++++++++++++++-------------
 pkgs/top-level/all-packages.nix |   4 +-
 2 files changed, 75 insertions(+), 51 deletions(-)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index 9766e58c15ae..f8cbf7d6cc47 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -1,59 +1,81 @@
-{ stdenv, fetchurl, patchelf, zlib, libmad, libpng12, libcaca, libGLU_combined, alsaLib, libpulseaudio
-, xorg }:
+{ stdenv, fetchurl, autoPatchelfHook, system, lib
+# Used by the ASCII build.
+, ncurses5
+# Used by the graphical build only.
+, SDL2, SDL2_image, SDL2_net, SDL2_mixer, SDL2_ttf
+, luajit
+}:
 
 let
+  version = "3.3.3";
+  sources = {
+    ascii = {
+      x86_64-linux = fetchurl {
+        url = "https://www.adom.de/home/download/current/adom_linux_ubuntu_64_${version}.tar.gz";
+        sha256 = "493ef76594c1f6a7f38dcf32a76cd107fb71dd12bf917c18fdeaebcac1a353b1";
+      };
+      i686-linux = fetchurl {
+        url = "https://www.adom.de/home/download/current/adom_linux_ubuntu_32_${version}.tar.gz";
+        sha256 = "0fayy4vz4zk45i77j5nb1jx7rkl65jyfdp2wy0y9sv9p980yz0q3";
+      };
+    };
+    graphical = {
+      x86_64-linux = fetchurl {
+        url = "https://www.indiedb.com/downloads/mirror/173928/115/4eb8407f7ab0e4143212c289acfbe735/";
+        sha256 = "047q472rrr2xwkq76431i4acbfic1q9d01x45y49bbp58fsgvkgd";
+      };
+      i686-linux = fetchurl {
+        url = "https://www.indiedb.com/downloads/mirror/173927/100/af42faf2994ef88e844fb630894f80c8";
+        sha256 = "08dn1504qjwznwmzh4304igbv8fx9azw8rq70724pv9if72yja77";
+      };
+    };
+  };
 
-  inherit (xorg) libXext libX11;
+  mkAdom = type: stdenv.mkDerivation {
+    name = "adom-${type}-${version}";
 
-  lpath = "${stdenv.cc.cc.lib}/lib64:" + stdenv.lib.makeLibraryPath [
-      zlib libmad libpng12 libcaca libXext libX11 libGLU_combined alsaLib libpulseaudio];
+    src = sources.${type}.${system};
 
-in
-stdenv.mkDerivation rec {
-  name = "adom-${version}-noteye";
-  version = "1.2.0_pre23";
+    nativeBuildInputs = [ autoPatchelfHook ];
 
-  src = fetchurl {
-    url = "http://ancardia.uk.to/download/adom_noteye_linux_ubuntu_64_${version}.tar.gz";
-    sha256 = "0sbn0csaqb9cqi0z5fdwvnymkf84g64csg0s9mm6fzh0sm2mi0hz";
-  };
+    buildInputs = [ ncurses5 ] ++ lib.optional (type == "graphical") [ 
+      SDL2 SDL2_image SDL2_net SDL2_mixer SDL2_ttf
+      luajit
+    ];
+
+    unpackPhase = ''
+      tar xzf $src
+      cd adom
+    '';
+
+    installPhase = ''
+      mkdir -p $out/share/adom $out/bin
+      cp -a * $out/share/adom
+
+      # Graphical build only.
+      if [[ -d lib ]]; then
+        rm $out/share/adom/lib/*
+        cp lib/{libstdc++,libnoteye}* $out/share/adom/lib/
+        addAutoPatchelfSearchPath $out/share/adom/lib
+      fi
+
+      cat >$out/bin/adom <<EOF
+      #! ${stdenv.shell}
+      cd $out/share/adom; exec adom
+      EOF
+      chmod +x $out/bin/adom
+    '';
+
+    meta = with stdenv.lib; {
+      description = "A rogue-like game with nice graphical interface";
+      homepage = http://adom.de/;
+      license = licenses.unfreeRedistributable;
+      maintainers = [maintainers.Baughn];
 
-  buildCommand = ''
-    . $stdenv/setup
-
-    unpackPhase
-
-    mkdir -pv $out
-    cp -r -t $out adom/*
-
-    chmod u+w $out/lib
-    for l in $out/lib/*so* ; do
-      chmod u+w $l
-      ${patchelf}/bin/patchelf \
-        --set-rpath "$out/lib:${lpath}" \
-        $l
-    done
-
-    ${patchelf}/bin/patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "$out/lib:${lpath}" \
-      $out/adom
-
-    mkdir $out/bin
-    cat >$out/bin/adom <<EOF
-    #! ${stdenv.shell}
-    (cd $out; exec $out/adom ; )
-    EOF
-    chmod +x $out/bin/adom
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A rogue-like game with nice graphical interface";
-    homepage = http://adom.de/;
-    license = licenses.unfreeRedistributable;
-    maintainers = [maintainers.smironov];
-
-    # Please, notify me (smironov) if you need the x86 version
-    platforms = ["x86_64-linux"];
+      platforms = platforms.linux;
+    };
   };
+in {
+  adom-ascii = mkAdom "ascii";
+  adom-graphical = mkAdom "graphical";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efe9dbd2e629..86edc96b51e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20491,7 +20491,9 @@ in
 
   _90secondportraits = callPackage ../games/90secondportraits { love = love_0_10; };
 
-  adom = callPackage ../games/adom { };
+  adom = (callPackage ../games/adom { }).adom-graphical;
+
+  adom-ascii = (callPackage ../games/adom { }).adom-ascii;
 
   airstrike = callPackage ../games/airstrike { };
 
