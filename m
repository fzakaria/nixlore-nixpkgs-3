From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] clar: init with clarissa.src
Date: Fri, 27 Sep 2019 15:48:25 +0000
Message-ID: <69660.patch.8224c8d13b2d@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660/commits/8224c8d13b2dc55a068409d683e299e35f14ff04
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/clarissa/clar.nix | 44 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +-
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/clarissa/clar.nix

diff --git a/pkgs/tools/networking/clarissa/clar.nix b/pkgs/tools/networking/clarissa/clar.nix
new file mode 100644
index 000000000000..af68c922952a
--- /dev/null
+++ b/pkgs/tools/networking/clarissa/clar.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv
+, clarissa
+, clar-oui
+, asciidoctor
+, dnsutils
+, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "clar";
+  version = clarissa.version;
+
+  src = clarissa.src;
+
+  nativeBuildInputs = [ asciidoctor makeWrapper ];
+
+  outputs = [ "out" "man" ];
+
+  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
+
+  dontBuild = true;
+  installTargets = [ "install-clar" ];
+  postInstall = ''
+    wrapProgram $out/bin/clar \
+      --prefix PATH : ${lib.makeBinPath [ clarissa dnsutils ]} \
+      --set CLAR_OUI ${clar-oui}/share/misc/clar_OUI.csv
+  '';
+
+  meta = with lib; {
+    description = "Utility for using clarissa's output";
+    longDescription = ''
+      This utility uses clarissa's output to provide a variety of formats and functions.
+      Such as: presenting the MAC and IP addresses along with an associated domain name
+      and the MAC vendor ID,
+      provide a near instantaneous arp-scan like output
+      and accessing clarissa's output without installing the daemon in the environment.
+    '';
+    homepage = "https://gitlab.com/evils/clarissa";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.evils ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c798666d88e8..21e057e4d58b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1854,7 +1854,7 @@ with pkgs;
   };
 
   clarissa = callPackage ../tools/networking/clarissa { };
-
+  clar = callPackage ../tools/networking/clarissa/clar.nix { };
   clar-oui = callPackage ../tools/networking/clarissa/oui.nix { };
 
   fedora-backgrounds = callPackage ../data/misc/fedora-backgrounds { };
