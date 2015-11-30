From: "Ingolf Wagner" <palipalo9@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renoise_beta: init / improvment (3.1.0 beta 4)
Date: Mon, 30 Nov 2015 18:11:04 +0000
Message-ID: <11363.patch.ec2853743030@nixpkgs.nixlore.dev>
In-Reply-To: <11363@nixpkgs.nixlore.dev>
References: <11363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11363/commits/ec2853743030958d81495fcc06fd7d8d063eac2b
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      |  1 +
 pkgs/applications/audio/renoise/beta.nix | 56 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 ++
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/audio/renoise/beta.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 1c55d2e2de83..cf275376145c 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -215,6 +215,7 @@
   page = "Carles Pagès <page@cubata.homelinux.net>";
   paholg = "Paho Lurie-Gregg <paho@paholg.com>";
   pakhfn = "Fedor Pakhomov <pakhfn@gmail.com>";
+  palo = "Ingolf Wanger <palipalo9@googlemail.com>";
   pashev = "Igor Pashev <pashev.igor@gmail.com>";
   pesterhazy = "Paulus Esterhazy <pesterhazy@gmail.com>";
   phausmann = "Philipp Hausmann <nix@314.ch>";
diff --git a/pkgs/applications/audio/renoise/beta.nix b/pkgs/applications/audio/renoise/beta.nix
new file mode 100644
index 000000000000..913b3e0d47d3
--- /dev/null
+++ b/pkgs/applications/audio/renoise/beta.nix
@@ -0,0 +1,56 @@
+{ stdenv, lib, requireFile, fetchurl, libX11, libXext, libXcursor, 
+  libXrandr, libjack2, alsaLib, personal_sha256, 
+  ... }:
+
+stdenv.mkDerivation rec {
+  name = "renoise_" + version ;
+  version = "beta_4";
+
+  buildInputs = [ libX11 libXext libXcursor libXrandr alsaLib libjack2 ];
+
+  src = let name = if builtins.currentSystem == "x86_64-linux" then
+                     "rns_3_1_0b4_linux_x86_64.tar.gz"
+                   else 
+                     "rns_3_1_0b4_linux_x86.tar.gz";
+            message = ''
+              please go to http://backstage.renoise.com/frontend/app/index.html#/login and download the binary.
+              import the binary by : nix-store --add-fixed sha256 ${name}
+              find out the hash by : shasum -a 256 ${name}
+              and set the hash in your /etc/nixos/configuration.nix or ~/.nixpkgs/config.nix
+              systemPackages = [ pkgs.renoise.override { personal_sha256 = "the_sum" } ]
+              '';
+        in 
+          requireFile {
+            name = name;
+            sha256 = personal_sha256;
+            message = message;
+          };
+
+  installPhase = ''
+    cp -r Resources $out
+
+    mkdir -p $out/lib/
+
+    mv $out/AudioPluginServer* $out/lib/
+
+    cp renoise $out/renoise
+
+    for path in ${toString buildInputs}; do
+      ln -s $path/lib/*.so* $out/lib/
+    done
+
+    ln -s ${stdenv.cc.cc}/lib/libstdc++.so.6 $out/lib/
+
+    mkdir $out/bin
+    ln -s $out/renoise $out/bin/renoise
+
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/lib $out/renoise
+  '';
+
+  meta = with stdenv.lib; {
+    description = "modern tracker-based DAW";
+    homepage = http://www.renoise.com/;
+    license = licenses.unfree;
+    maintainers = [ maintainers.palo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddf2f907ebca..043472a3ef07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12749,6 +12749,10 @@ let
     demo = false;
   };
 
+  renoise_beta = callPackage ../applications/audio/renoise/beta.nix {
+    personal_sha256 = "2dff3f731e0f91e17682aca1bb8f6922ded0fb76d15338f9746c0538f9a68350";
+  };
+
   rapcad = callPackage ../applications/graphics/rapcad {};
 
   rapidsvn = callPackage ../applications/version-management/rapidsvn { };
