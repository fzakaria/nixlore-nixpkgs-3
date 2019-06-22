From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rust: fix hardcoded target/release paths
Date: Sat, 22 Jun 2019 19:13:52 +0000
Message-ID: <63666.patch.29b369a56b06@nixpkgs.nixlore.dev>
In-Reply-To: <63666@nixpkgs.nixlore.dev>
References: <63666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63666/commits/29b369a56b068bb766d998d9804a1ab73dc5e510
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/zcash/librustzcash/default.nix   | 2 +-
 pkgs/applications/misc/alacritty/default.nix                | 6 +++---
 pkgs/applications/networking/dyndns/cfdyndns/default.nix    | 2 +-
 .../version-management/git-and-tools/git-ignore/default.nix | 2 +-
 pkgs/applications/window-managers/wtftw/default.nix         | 2 +-
 pkgs/development/tools/rust/racerd/default.nix              | 2 +-
 pkgs/tools/misc/fd/default.nix                              | 6 +++---
 pkgs/tools/misc/lsd/default.nix                             | 6 +++---
 pkgs/tools/networking/tox-node/default.nix                  | 2 +-
 pkgs/tools/text/ripgrep/default.nix                         | 6 +++---
 10 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/altcoins/zcash/librustzcash/default.nix b/pkgs/applications/altcoins/zcash/librustzcash/default.nix
index 3aeee7e6972f..40bc651e4f55 100644
--- a/pkgs/applications/altcoins/zcash/librustzcash/default.nix
+++ b/pkgs/applications/altcoins/zcash/librustzcash/default.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
 
   installPhase = ''
     mkdir -p $out/lib
-    cp target/release/librustzcash.a $out/lib/
+    cp $releaseDir/librustzcash.a $out/lib/
     mkdir -p $out/include
     cp include/librustzcash.h $out/include/
   '';
diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index dddf8d93412d..cf6c71ee3d06 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -76,16 +76,16 @@ in buildRustPackage rec {
 
   outputs = [ "out" "terminfo" ];
 
-  postBuild = lib.optionalString stdenv.isDarwin "make app";
+  postBuild = lib.optionalString stdenv.isDarwin "make app RELEASE_DIR=$releaseDir";
 
   installPhase = ''
     runHook preInstall
 
-    install -D target/release/alacritty $out/bin/alacritty
+    install -D $releaseDir/alacritty $out/bin/alacritty
 
   '' + (if stdenv.isDarwin then ''
     mkdir $out/Applications
-    cp -r target/release/osx/Alacritty.app $out/Applications/Alacritty.app
+    cp -r $releaseDir/osx/Alacritty.app $out/Applications/Alacritty.app
   '' else ''
     install -D extra/linux/alacritty.desktop -t $out/share/applications/
     install -D extra/logo/alacritty-term.svg $out/share/icons/hicolor/scalable/apps/Alacritty.svg
diff --git a/pkgs/applications/networking/dyndns/cfdyndns/default.nix b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
index a5b4c577b4cb..257dabd48783 100644
--- a/pkgs/applications/networking/dyndns/cfdyndns/default.nix
+++ b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
@@ -18,7 +18,7 @@ buildRustPackage rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp -p target/release/cfdyndns $out/bin/
+    cp -p $releaseDir/cfdyndns $out/bin/
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix b/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
index 99be85e09b1e..eefce2ae548a 100644
--- a/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-ignore/default.nix
@@ -24,7 +24,7 @@ buildRustPackage rec {
   outputs = [ "out" "man" ];
   preFixup = ''
     mkdir -p "$man/man/man1"
-    cp target/release/build/git-ignore-*/out/git-ignore.1 "$man/man/man1/"
+    cp $releaseDir/build/git-ignore-*/out/git-ignore.1 "$man/man/man1/"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/window-managers/wtftw/default.nix b/pkgs/applications/window-managers/wtftw/default.nix
index 60d3e61fdf96..083ec1e514ac 100644
--- a/pkgs/applications/window-managers/wtftw/default.nix
+++ b/pkgs/applications/window-managers/wtftw/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/share/xsessions
-    cp -p target/release/wtftw $out/bin/
+    cp -p $releaseDir/wtftw $out/bin/
     echo "[Desktop Entry]
       Name=wtftw
       Exec=$out/bin/wtftw
diff --git a/pkgs/development/tools/rust/racerd/default.nix b/pkgs/development/tools/rust/racerd/default.nix
index ae282584aaff..24d1c9464b00 100644
--- a/pkgs/development/tools/rust/racerd/default.nix
+++ b/pkgs/development/tools/rust/racerd/default.nix
@@ -22,7 +22,7 @@ buildRustPackage rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp -p target/release/racerd $out/bin/
+    cp -p $releaseDir/racerd $out/bin/
     wrapProgram $out/bin/racerd --set RUST_SRC_PATH "$RUST_SRC_PATH"
   '';
 
diff --git a/pkgs/tools/misc/fd/default.nix b/pkgs/tools/misc/fd/default.nix
index 64bceb355a29..7dff8d8572ca 100644
--- a/pkgs/tools/misc/fd/default.nix
+++ b/pkgs/tools/misc/fd/default.nix
@@ -16,11 +16,11 @@ rustPlatform.buildRustPackage rec {
   preFixup = ''
     install -Dm644 "$src/doc/fd.1" "$out/man/man1/fd.1"
 
-    install -Dm644 target/release/build/fd-find-*/out/fd.bash \
+    install -Dm644 $releaseDir/build/fd-find-*/out/fd.bash \
       "$out/share/bash-completion/completions/fd.bash"
-    install -Dm644 target/release/build/fd-find-*/out/fd.fish \
+    install -Dm644 $releaseDir/build/fd-find-*/out/fd.fish \
       "$out/share/fish/vendor_completions.d/fd.fish"
-    install -Dm644 target/release/build/fd-find-*/out/_fd \
+    install -Dm644 $releaseDir/build/fd-find-*/out/_fd \
       "$out/share/zsh/site-functions/_fd"
   '';
 
diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
index 3b9fc5ae691d..bf0b6547b758 100644
--- a/pkgs/tools/misc/lsd/default.nix
+++ b/pkgs/tools/misc/lsd/default.nix
@@ -14,9 +14,9 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "095jf63jyd485fk8pl7grvycn7pkwnxdm5lwkmfl9p46m8q1qqr2";
 
   preFixup = ''
-    install -Dm644 -t $out/share/zsh/site-functions/ target/release/build/lsd-*/out/_lsd
-    install -Dm644 -t $out/share/fish/vendor_completions.d/ target/release/build/lsd-*/out/lsd.fish
-    install -Dm644 -t $out/share/bash-completion/completions/ target/release/build/lsd-*/out/lsd.bash
+    install -Dm644 -t $out/share/zsh/site-functions/ $releaseDir/build/lsd-*/out/_lsd
+    install -Dm644 -t $out/share/fish/vendor_completions.d/ $releaseDir/build/lsd-*/out/lsd.fish
+    install -Dm644 -t $out/share/bash-completion/completions/ $releaseDir/build/lsd-*/out/lsd.bash
   '';
 
   # Some tests fail, but Travis ensures a proper build
diff --git a/pkgs/tools/networking/tox-node/default.nix b/pkgs/tools/networking/tox-node/default.nix
index f72d004c291b..7a1f6d7f1cb3 100644
--- a/pkgs/tools/networking/tox-node/default.nix
+++ b/pkgs/tools/networking/tox-node/default.nix
@@ -24,7 +24,7 @@ buildRustPackage rec {
   installPhase = ''
     runHook preInstall
 
-    install -D target/release/tox-node $out/bin/tox-node
+    install -D $releaseDir/tox-node $out/bin/tox-node
 
     runHook postInstall
   '';
diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 311767a786fc..4cad40e51695 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -24,11 +24,11 @@ rustPlatform.buildRustPackage rec {
 
   preFixup = ''
     mkdir -p "$out/man/man1"
-    cp target/release/build/ripgrep-*/out/rg.1 "$out/man/man1/"
+    cp $releaseDir/build/ripgrep-*/out/rg.1 "$out/man/man1/"
 
     mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
-    cp target/release/build/ripgrep-*/out/rg.bash "$out/share/bash-completion/completions/"
-    cp target/release/build/ripgrep-*/out/rg.fish "$out/share/fish/vendor_completions.d/"
+    cp $releaseDir/build/ripgrep-*/out/rg.bash "$out/share/bash-completion/completions/"
+    cp $releaseDir/build/ripgrep-*/out/rg.fish "$out/share/fish/vendor_completions.d/"
     cp "$src/complete/_rg" "$out/share/zsh/site-functions/"
   '';
 
