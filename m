From: "Ronny Esterluss" <ronny@daogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog version update to 5.0.4
Date: Wed, 22 Oct 2014 18:28:43 +0000
Message-ID: <4620.patch.04dff62223c5@nixpkgs.nixlore.dev>
In-Reply-To: <4620@nixpkgs.nixlore.dev>
References: <4620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4620/commits/04dff62223c5648a9fe0b1d8bd005eeb659ca427
X-GitHub-Login: esterlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dd-agent/default.nix | 58 +++++++++++++++-------
 pkgs/top-level/all-packages.nix            |  2 +-
 2 files changed, 42 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
index 8ff45e733fb9..7909e7149985 100644
--- a/pkgs/tools/networking/dd-agent/default.nix
+++ b/pkgs/tools/networking/dd-agent/default.nix
@@ -1,35 +1,59 @@
-{ stdenv, fetchFromGitHub, python, pythonPackages, sysstat, unzip, tornado
-, makeWrapper }:
+{ stdenv, curl, fetchFromGitHub, makeWrapper, pythonPackages, sysstat }:
 
 stdenv.mkDerivation rec {
-  version = "4.3.1";
+  version = "5.0.4";
   name = "dd-agent-${version}";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-agent";
     rev = version;
-    sha256 = "0z6b1s30fyd9ldahizrjwcxx7c7dd74xsqy19j3qykrb25j9cvmn";
+    sha256 = "1hnz6g366gnbn4d9v413jz7m91b2rvi4rqn4ngcfzmm6abmfr497";
   };
 
-  buildInputs = [ python unzip makeWrapper pythonPackages.psycopg2 ];
-  propagatedBuildInputs = [ python tornado ];
+  buildInputs = [ curl makeWrapper pythonPackages.virtualenv ];
 
-  postUnpack = "export sourceRoot=$sourceRoot/packaging";
+  dontBuild = true;
 
-  makeFlags = [ "BUILD=$(out)" ];
-
-  installTargets = [ "install_base" "install_full" ];
-
-  postInstall = ''
-    mv $out/usr/* $out
-    rmdir $out/usr
+  installPhase = ''
+    # copy source
+    SRC="$out/share/datadog/agent/"
+    mkdir -p "$SRC"
+    cp -r ./checks "$SRC"
+    cp -r ./checks.d "$SRC"
+    cp -r ./dogstream "$SRC"
+    cp -r ./pup "$SRC"
+    cp -r ./resources "$SRC"
+    cp -r ./*.py "$SRC"
+    cp -r ./LICENSE* "$SRC"
+    cp -r ./datadog-cert.pem "$SRC"
+    ETC="$out/etc/dd-agent"
+    mkdir -p "$ETC"
+    cp -r ./conf.d "$ETC"
+    cp -r ./datadog.conf.example "$ETC"
+    BIN="$out/bin"
+    mkdir -p "$BIN"
+    ln -sf ../share/datadog/agent/dogstatsd.py  "$BIN/dogstatsd"
+    ln -sf ../share/datadog/agent/agent.py      "$BIN/dd-agent"
+    ln -sf ../share/datadog/agent/ddagent.py    "$BIN/dd-forwarder"
+    chmod 755 "$BIN/dogstatsd"
+    chmod 755 "$BIN/dd-agent"
+    chmod 755 "$BIN/dd-forwarder"
+    # apply virtualenv requirements
+    virtualenv $out/virtualenv
+    source $out/virtualenv/bin/activate
+    HOME=$out pip install -r ${src}/requirements.txt
+    # patch sysstat calls
+    substituteInPlace "$SRC/checks/system/unix.py" --replace "Popen(['iostat'" "Popen(['${sysstat}/${sysstat}/bin/iostat'"
+    substituteInPlace "$SRC/checks/system/unix.py" --replace 'Popen(["iostat"' 'Popen(["${sysstat}/${sysstat}/bin/iostat"'
+    substituteInPlace "$SRC/checks/system/unix.py" --replace "Popen(['mpstat'" "Popen(['${sysstat}/${sysstat}/bin/mpstat'"
+    # wrap virtualenv
     wrapProgram $out/bin/dd-forwarder \
-      --prefix PYTHONPATH : $PYTHONPATH
+      --run "source $out/virtualenv/bin/activate" \
     wrapProgram $out/bin/dd-agent \
-      --prefix PYTHONPATH : $PYTHONPATH
+      --run "source $out/virtualenv/bin/activate" \
     wrapProgram $out/bin/dogstatsd \
-      --prefix PYTHONPATH : $PYTHONPATH
+      --run "source $out/virtualenv/bin/activate" \
   '';
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5dcc5042f12b..c9be335c3cbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8925,7 +8925,7 @@ let
     inherit (gnome) GConf libglade;
   };
 
-  dd-agent = callPackage ../tools/networking/dd-agent { inherit (pythonPackages) tornado; };
+  dd-agent = callPackage ../tools/networking/dd-agent { inherit (pythonPackages); };
 
   deadbeef = callPackage ../applications/audio/deadbeef {
     pulseSupport = config.pulseaudio or true;
