From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] wrap the program into environment
Date: Mon, 29 May 2017 07:42:56 +0000
Message-ID: <26202.patch.ee4041496423@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202/commits/ee40414964232a1a21b51f95995c7a755cfa02e2
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/vagrant_libvirt/default.nix         | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/vagrant_libvirt/default.nix b/pkgs/development/tools/vagrant_libvirt/default.nix
index 36c08850e328..ac989ce89cc6 100644
--- a/pkgs/development/tools/vagrant_libvirt/default.nix
+++ b/pkgs/development/tools/vagrant_libvirt/default.nix
@@ -12,26 +12,32 @@ stdenv.mkDerivation rec {
   buildInputs = [ makeWrapper bundler libvirt pkgconfig bundix git ]
     ++ stdenv.lib.optional stdenv.isDarwin [ p7zip xar gzip cpio ];
 
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+
   #env = "test";
   env = bundlerEnv {
     inherit name;
     inherit ruby;
-    gemfile = ./Gemfile;
-    lockfile = ./Gemfile.lock;
-    gemset = ./gemset.nix;
+    inherit gemfile;
+    inherit lockfile;
+    inherit gemset;
+    #gemfile = ./Gemfile;
+    #lockfile = ./Gemfile.lock;
+    #gemset = ./gemset.nix;
   };
 
   #phases = [ "installPhase" ];
 
   installPhase = ''
     mkdir -p $out/bin;
+    #cp ${gemfile} $out/Gemfile
+    #cp ${lockfile} $out/Gemfile.lock
+    cp -r * "$out"
 
-    makeWrapper ${env}/bin/vagrant $out/bin/vagrant --run "extraFlagsArray+=(); extraFlagsArray+=('--with-libvirt-lib=${libvirt}/lib'); extraFlagsArray+=('--with-libvirt-include=${libvirt}/include');
-
-    # install vagrant
-    export HOME=$out
-    export GEM_HOME=$out
-    bundle install
+    wrapProgram "$out/bin/vagrant" --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libxml2 libxslt ]}" \
+                                   --prefix LD_LIBRARY_PATH : "$out/lib"
   '';
 
   meta = with stdenv.lib; {
