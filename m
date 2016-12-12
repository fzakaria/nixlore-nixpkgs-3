From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "helm (kubernetes): init at v2.0.2"
Date: Mon, 12 Dec 2016 23:36:01 +0000
Message-ID: <21107.patch.e955e64fd81b@nixpkgs.nixlore.dev>
In-Reply-To: <21107@nixpkgs.nixlore.dev>
References: <21107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21107/commits/e955e64fd81be6849d5ab7d62d9f3c61007a433d
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 -
 .../networking/cluster/helm/default.nix       | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/helm/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 282588569170..8a3584b0b8d0 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -384,7 +384,6 @@
   retrry = "Tadas Barzdžius <retrry@gmail.com>";
   rick68 = "Wei-Ming Yang <rick68@gmail.com>";
   rickynils = "Rickard Nilsson <rickynils@gmail.com>";
-  rlupton20 = "Richard Lupton <richard.lupton@gmail.com>";
   rnhmjoj = "Michele Guerini Rocco <micheleguerinirocco@me.com>";
   rob = "Rob Vermaas <rob.vermaas@gmail.com>";
   robberer = "Longrin Wischnewski <robberer@freakmail.de>";
diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
deleted file mode 100644
index 58ac31ce49f5..000000000000
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ stdenv, fetchurl, kubernetes }:
-let
-  arch = if stdenv.isLinux
-         then "linux-amd64"
-         else "darwin-amd64";
-  checksum = if stdenv.isLinux
-             then "dad3791fb07e6cf34f4cf611728cb8ae109a75234498a888529a68ac6923f200"
-             else "d27bd7e40e12c0a5f08782a8a883166008565b28e0b82126d2089300ff3f8465";
-in
-stdenv.mkDerivation rec {
-  pname = "helm";
-  version = "2.0.2";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "https://kubernetes-helm.storage.googleapis.com/helm-v${version}-${arch}.tar.gz";
-    sha256 = "${checksum}";
-  };
-
-  preferLocalBuild = true;
-
-  buildInputs = [ ];
-
-  propagatedBuildInputs = [ kubernetes ];
-
-  phases = [ "buildPhase" "installPhase" ];
-
-  buildPhase = ''
-    mkdir -p $out/bin
-  '';
-
-  installPhase = ''
-    tar -xvzf $src
-    cp ${arch}/helm $out/bin/${pname}
-    chmod +x $out/bin/${pname}
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/kubernetes/helm;
-    description = "A package manager for kubernetes";
-    license = licenses.asl20;
-    maintainers = [ maintainers.rlupton20 ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb6c118d1f9b..0b94668c5542 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13360,8 +13360,6 @@ in
 
   hello = callPackage ../applications/misc/hello { };
 
-  kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
-
   helmholtz = callPackage ../applications/audio/pd-plugins/helmholtz { };
 
   heme = callPackage ../applications/editors/heme { };
