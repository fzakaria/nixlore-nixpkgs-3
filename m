From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] osinfo-db: init at 20170813
Date: Tue, 19 Dec 2017 07:16:54 +0000
Message-ID: <32833.patch.7f18bbb6426a@nixpkgs.nixlore.dev>
In-Reply-To: <32833@nixpkgs.nixlore.dev>
References: <32833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32833/commits/7f18bbb6426a77a1f5d4930e30ba2702c439596e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/osinfo-db/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/data/misc/osinfo-db/default.nix

diff --git a/pkgs/data/misc/osinfo-db/default.nix b/pkgs/data/misc/osinfo-db/default.nix
new file mode 100644
index 000000000000..c38097abde97
--- /dev/null
+++ b/pkgs/data/misc/osinfo-db/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, osinfo-db-tools, intltool, libxml2 }:
+
+stdenv.mkDerivation rec {
+  name = "osinfo-db-20170813";
+
+  src = fetchurl {
+    url = "https://releases.pagure.org/libosinfo/${name}.tar.xz";
+    sha256 = "0v9i325aaflzj2y5780mj9b0jv5ysb1bn90bm3s4f2ck5n124ffw";
+  };
+
+  nativeBuildInputs = [ osinfo-db-tools intltool libxml2 ];
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    osinfo-db-import --dir "$out/share/osinfo" "${src}"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Osinfo database of information about operating systems for virtualization provisioning tools";
+    homepage = https://libosinfo.org/;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d255e8ba8804..4ad7f5ed472e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10312,6 +10312,7 @@ with pkgs;
 
   osm-gps-map = callPackage ../development/libraries/osm-gps-map { };
 
+  osinfo-db = callPackage ../data/misc/osinfo-db { };
   osinfo-db-tools = callPackage ../tools/misc/osinfo-db-tools { };
 
   p11_kit = callPackage ../development/libraries/p11-kit { };
