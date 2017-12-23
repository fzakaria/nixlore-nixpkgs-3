From: "Zander Bolgar" <lezed1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: init at 2017.12.1
Date: Sat, 23 Dec 2017 03:02:13 +0000
Message-ID: <32998.patch.3c0b63f68222@nixpkgs.nixlore.dev>
In-Reply-To: <32998@nixpkgs.nixlore.dev>
References: <32998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32998/commits/3c0b63f682222f614358019baf1de24e0afd02e2
X-GitHub-Login: lezed1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../networking/cloudflare-warp/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/networking/cloudflare-warp/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index eac6a7059ad8..8a88cddae4c8 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -363,6 +363,7 @@
   leonardoce = "Leonardo Cecchi <leonardo.cecchi@gmail.com>";
   lethalman = "Luca Bruno <lucabru@src.gnome.org>";
   lewo = "Antoine Eiche <lewo@abesis.fr>";
+  lezed1 = "Zander Bolgar <lezed1@gmail.com>";
   lheckemann = "Linus Heckemann <git@sphalerite.org>";
   lhvwb = "Nathaniel Baxter <nathaniel.baxter@gmail.com>";
   lihop = "Leroy Hopson <nixos@leroy.geek.nz>";
diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
new file mode 100644
index 000000000000..f59f2d992ef7
--- /dev/null
+++ b/pkgs/tools/networking/cloudflare-warp/default.nix
@@ -0,0 +1,52 @@
+{ fetchurl, stdenv }:
+
+assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
+
+let
+  version = "2017.12.1";
+in let
+  cloudflare-warp = stdenv.mkDerivation rec {
+    name = "cloudflare-warp-${version}-bin";
+
+    src =
+      if stdenv.system == "i686-linux" then
+        fetchurl {
+          name = "${name}.tgz";
+          url = "https://bin.equinox.io/c/2ovkwS9YHaP/warp-stable-linux-386.tgz";
+          sha256 = "0cvd0jfvw1jcslx07avvsmykbr283n27q790mc0jhwdxqli7qvdl";
+        }
+      else
+        fetchurl {
+          name = "${name}.tgz";
+          url = "https://bin.equinox.io/c/2ovkwS9YHaP/warp-stable-linux-amd64.tgz";
+          sha256 = "0srd0wp87ycg7nzkx1cpyhyz0r2nbz3kccqbnx9wp5ix3gxlsdj7";
+        };
+
+    buildCommand = ''
+      tar xvf ${src}
+      mkdir -p $out/bin
+      mv cloudflare-warp $out/bin/cloudflare-warp
+      patchelf --shrink-rpath $out/bin/cloudflare-warp
+      strip $out/bin/cloudflare-warp
+    '';
+
+    meta = with stdenv.lib; {
+      description = "Exposes applications running on your local web server";
+      longDescription = "Exposes applications running on your local web server, on any network with an Internet connection without adding DNS records, configuring the firewall, configuring the router or opening ports.";
+      homepage = "https://warp.cloudflare.com/";
+      maintainers = with maintainers; [ lezed1 ];
+      license = licenses.unfree;
+    };
+  };
+in stdenv.mkDerivation {
+  name = "cloudflare-warp-${version}";
+
+  phases = [ "installPhase" ];
+  installPhase = ''
+    mkdir -p $out/bin
+    echo $(< $NIX_CC/nix-support/dynamic-linker) ${cloudflare-warp}/bin/cloudflare-warp \"\$@\" > $out/bin/cloudflare-warp
+    chmod +x $out/bin/cloudflare-warp
+  '';
+
+  meta = cloudflare-warp.meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4cd2fbe579a..65a89c1ce7e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -957,6 +957,8 @@ with pkgs;
 
   clipster = callPackage ../tools/misc/clipster { };
 
+  cloudflare-warp = callPackage ../tools/networking/cloudflare-warp { };
+
   coprthr = callPackage ../development/libraries/coprthr {
     flex = flex_2_5_35;
   };
