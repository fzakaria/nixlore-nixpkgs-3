From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Added the non suite
Date: Sat, 10 Oct 2015 16:01:58 +0000
Message-ID: <10305.patch.670426a79c90@nixpkgs.nixlore.dev>
In-Reply-To: <10305@nixpkgs.nixlore.dev>
References: <10305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10305/commits/670426a79c907e81e958a0ec35cd56c07654e30e
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/non/default.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/applications/audio/non/default.nix

diff --git a/pkgs/applications/audio/non/default.nix b/pkgs/applications/audio/non/default.nix
new file mode 100644
index 000000000000..87a979f667f5
--- /dev/null
+++ b/pkgs/applications/audio/non/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, cairo, libjpeg, libXft, pkgconfig, python2, ntk, libsndfile, libjack2, libsigcxx, liblo, liblrdf, ladspaH}:
+
+stdenv.mkDerivation rec {
+  name = "non-DAW";
+  version = "2015-10-28";
+  src = fetchgit {
+    url = "git://github.com/original-make/non.git";
+    sha256 = "13ciagbzm67izb0siyb5xw6n8bla9kkyarqbp9mjzsh87kamv4b8";
+  };
+
+    buildInputs = [ stdenv pkgconfig  python2 cairo libjpeg ntk libjack2  libsndfile ladspaH liblrdf liblo libsigcxx];
+    configurePhase = ''python waf configure --prefix=$out'';
+    buildPhase = ''python waf build'';
+    installPhase = ''python waf install'';
+
+  meta = {
+    description = "Lightweight and lightning fast Digital Audio Workstation";
+    version = "${version}";
+    homepage = "http://non.tuxfamily.org/";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
+
