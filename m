From: "makefu" <makefu@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] udpt: init at 2016-02-20
Date: Sun, 02 Oct 2016 20:15:20 +0000
Message-ID: <19171.patch.13696472282a@nixpkgs.nixlore.dev>
In-Reply-To: <19171@nixpkgs.nixlore.dev>
References: <19171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19171/commits/13696472282a10491a818e4e2c78cb64323205a0
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/udpt/default.nix   | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/udpt/default.nix

diff --git a/pkgs/servers/udpt/default.nix b/pkgs/servers/udpt/default.nix
new file mode 100644
index 000000000000..d864df1c7b75
--- /dev/null
+++ b/pkgs/servers/udpt/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, boost, sqlite }:
+
+stdenv.mkDerivation rec {
+  name = "udpt-${version}";
+  version = "2016-02-20"; # v2.0-rc0 with sample config
+
+  enableParallelBuilding = true;
+
+  src = fetchFromGitHub {
+    owner = "naim94a";
+    repo = "udpt";
+    rev = "0790558de8b5bb841bb10a9115bbf72c3b4711b5";
+    sha256 = "0rgkjwvnqwbnqy7pm3dk176d3plb5lypaf12533yr0yfzcp6gnzk";
+  };
+
+  buildInputs = [ boost sqlite ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/etc/
+    cp udpt $out/bin
+    cp udpt.conf $out/etc/
+  '';
+
+  meta = {
+    description = "A lightweight UDP torrent tracker";
+    homepage = https://naim94a.github.io/udpt;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ makefu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b45c9a6f5d4..0a06159f8087 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3892,6 +3892,8 @@ in
 
   udftools = callPackage ../tools/filesystems/udftools {};
 
+  udpt = callPackage ../servers/udpt { };
+
   udptunnel = callPackage ../tools/networking/udptunnel { };
 
   ufraw = callPackage ../applications/graphics/ufraw { };
