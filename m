From: =?utf-8?q?Tim_J=C3=A4ger?= <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lumo: init at 1.8.0-beta
Date: Wed, 10 Jan 2018 07:37:49 +0000
Message-ID: <33691.patch.35c68c3ca541@nixpkgs.nixlore.dev>
In-Reply-To: <33691@nixpkgs.nixlore.dev>
References: <33691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33691/commits/35c68c3ca541cff3fdee884478c9aec536988ee4
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/clojure/lumo.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/interpreters/clojure/lumo.nix

diff --git a/pkgs/development/interpreters/clojure/lumo.nix b/pkgs/development/interpreters/clojure/lumo.nix
new file mode 100644
index 000000000000..a9444419dc75
--- /dev/null
+++ b/pkgs/development/interpreters/clojure/lumo.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "lumo-${version}";
+  version = "1.8.0-beta";
+
+  src = fetchurl {
+    url = "https://github.com/anmonteiro/lumo/releases/download/${version}/lumo_linux64.zip";
+    sha256 = "0p06994w48pbgy8xwc1sz3gg609ardsdhmjafdf7qk4gclyiqs5i";
+  };
+
+  buildInputs = [ unzip ];
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  unpackPhase = ''
+     unzip -j $src
+  '';
+
+  installPhase = ''
+    patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath ${stdenv.cc.cc.lib}/lib64 lumo
+    mkdir -p $out/bin
+    cp lumo $out/bin/lumo
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/anmonteiro/lumo/;
+    description = "Fast, cross-platform, standalone ClojureScript environment";
+    maintainers = [ maintainers.jgertm ];
+    license = licenses.epl10;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0d310984ffe..e6d95806822d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6603,6 +6603,8 @@ with pkgs;
 
   clooj = callPackage ../development/interpreters/clojure/clooj.nix { };
 
+  lumo = callPackage ../development/interpreters/clojure/lumo.nix { };
+
   dhall = haskell.lib.justStaticExecutables haskellPackages.dhall;
 
   dhall-nix = haskell.lib.justStaticExecutables haskellPackages.dhall-nix;
