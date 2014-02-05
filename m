From: "Moritz Maxeiner" <moritz@ucworks.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add indentation for multi-line strings in seafile-client expression
Date: Wed, 05 Feb 2014 08:54:35 +0000
Message-ID: <1680.patch.0fef1c502b3d@nixpkgs.nixlore.dev>
In-Reply-To: <1680@nixpkgs.nixlore.dev>
References: <1680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1680/commits/0fef1c502b3de6e28596308e5e6208a8ea1e3f71
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seafile-client/default.nix      | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
index 82e5d08da413..4ab0a9f80690 100644
--- a/pkgs/applications/networking/seafile-client/default.nix
+++ b/pkgs/applications/networking/seafile-client/default.nix
@@ -14,19 +14,19 @@ stdenv.mkDerivation rec
   buildInputs = [ pkgconfig cmake qt4 seafile-shared makeWrapper ];
 
   builder = writeScript "${name}-builder.sh" ''
-  source $stdenv/setup
+    source $stdenv/setup
 
-  tar xvfz $src
-  cd seafile-client-*
+    tar xvfz $src
+    cd seafile-client-*
 
-  cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_PREFIX="$out" .
-  make -j1
+    cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_PREFIX="$out" .
+    make -j1
 
-  make install
+    make install
 
-  wrapProgram $out/bin/seafile-applet \
-    --suffix PATH : ${ccnet}/bin:${seafile-shared}/bin
-  '';
+    wrapProgram $out/bin/seafile-applet \
+      --suffix PATH : ${ccnet}/bin:${seafile-shared}/bin
+    '';
 
   meta =
   {
