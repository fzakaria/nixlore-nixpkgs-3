From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] Remove vessel
Date: Mon, 07 Apr 2014 14:14:09 +0000
Message-ID: <2160.patch.3f9367261870@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/3f9367261870967759b29a0d56fb4c93c5e99385
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile should not be used in nixpkgs
---
 pkgs/games/vessel/default.nix   | 83 ---------------------------------
 pkgs/games/vessel/isatty.c      |  6 ---
 pkgs/top-level/all-packages.nix |  2 -
 3 files changed, 91 deletions(-)
 delete mode 100644 pkgs/games/vessel/default.nix
 delete mode 100644 pkgs/games/vessel/isatty.c

diff --git a/pkgs/games/vessel/default.nix b/pkgs/games/vessel/default.nix
deleted file mode 100644
index 9b9dd6c1f43f..000000000000
--- a/pkgs/games/vessel/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{ stdenv, requireFile, SDL, pulseaudio, alsaLib }:
-
-stdenv.mkDerivation rec {
-  name = "vessel-12082012";
-
-  goBuyItNow = '' 
-    We cannot download the full version automatically, as you require a license.
-    Once you bought a license, you need to add your downloaded version to the nix store.
-    You can do this by using "nix-prefetch-url file://${name}-bin" in the
-    directory where you saved it.
-  ''; 
-
-  src = if (stdenv.isi686) then
-    requireFile {
-      message = goBuyItNow;
-      name = "${name}-bin";
-      sha256 = "1vpwcrjiln2mx43h7ib3jnccyr3chk7a5x2bw9kb4lw8ycygvg96";
-    } else throw "unsupported platform ${stdenv.s:ystem} only i686-linux supported for now.";
-
-  phases = "installPhase";
-  ld_preload = ./isatty.c;
-
-  libPath = stdenv.lib.makeLibraryPath [ stdenv.gcc.gcc stdenv.gcc.libc ] 
-    + ":" + stdenv.lib.makeLibraryPath [ SDL pulseaudio alsaLib ] ;
-
-  installPhase = ''
-    ensureDir $out/libexec/strangeloop/vessel/
-    ensureDir $out/bin
-
-    # allow scripting of the mojoinstaller
-    gcc -fPIC -shared -o isatty.so $ld_preload
-
-    echo @@@ 
-    echo @@@ this next step appears to hang for a while
-    echo @@@ 
-
-    # if we call ld.so $(bin) we don't need to set the ELF interpreter, and save a patchelf step. 
-    LD_PRELOAD=./isatty.so $(cat $NIX_GCC/nix-support/dynamic-linker) $src << IM_A_BOT
-    n
-    $out/libexec/strangeloop/vessel/
-    IM_A_BOT
-
-    # use nix SDL libraries
-    rm $out/libexec/strangeloop/vessel/x86/libSDL*
-    rm $out/libexec/strangeloop/vessel/x86/libstdc++*
-
-    # props to Ethan Lee (the Vessel porter) for understanding
-    # how $ORIGIN works in rpath. There is hope for humanity. 
-    patchelf \
-      --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" \
-      --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
-      $out/libexec/strangeloop/vessel/x86/vessel.x86
-
-    # we need to libs to find their deps
-    for lib in $out/libexec/strangeloop/vessel/x86/lib* ; do
-    patchelf \
-      --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
-      $lib
-    done
-
-    cat > $out/bin/Vessel << EOW
-    #!/bin/sh
-    cd $out/libexec/strangeloop/vessel/
-    exec ./x86/vessel.x86
-    EOW
-
-    chmod +x $out/bin/Vessel
-  '';
-
-  meta = {
-    description = "A fluid physics based puzzle game";
-    longDescription = ''
-      Living liquid machines have overrun this world of unstoppable progress,
-      and it is the role of their inventor, Arkwright, to stop the chaos they are
-      causing. Vessel is a game about a man with the power to bring ordinary matter
-      to life, and all the consequences that ensue.
-    '';
-    homepage = http://www.strangeloopgames.com;
-    license = [ "unfree" ];
-    maintainers = with stdenv.lib.maintainers; [ jcumming ];
-  };
-
-}
diff --git a/pkgs/games/vessel/isatty.c b/pkgs/games/vessel/isatty.c
deleted file mode 100644
index 38ee2b6ce2e8..000000000000
--- a/pkgs/games/vessel/isatty.c
+++ /dev/null
@@ -1,6 +0,0 @@
-// We override isatty to help 'automate' installers. 
-
-// Some installers (mojoinstall) have a stdio GUI that refuses to run if you
-// feed it a file on stdin. This should help that. 
-
-int isatty(int fd) { return 1; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5339fbc8108..d096ceb7042f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9847,8 +9847,6 @@ let
 
   vectoroids = callPackage ../games/vectoroids { };
 
-  vessel = callPackage_i686 ../games/vessel { };
-
   warmux = callPackage ../games/warmux { };
 
   warsow = callPackage ../games/warsow {
