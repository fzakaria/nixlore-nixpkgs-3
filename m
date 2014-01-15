From: "Roger Mason" <rmason@mun.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] New package: math/fricas, a computer algebra system
Date: Wed, 15 Jan 2014 19:54:06 +0000
Message-ID: <1532.patch.94faa81b7642@nixpkgs.nixlore.dev>
In-Reply-To: <1532@nixpkgs.nixlore.dev>
References: <1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1532/commits/94faa81b76424b76e89ba30b0ffd56eaa3761029
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/fricas/default.nix           | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/applications/science/math/fricas/default.nix

diff --git a/pkgs/applications/science/math/fricas/default.nix b/pkgs/applications/science/math/fricas/default.nix
new file mode 100644
index 000000000000..42cac4af169b
--- /dev/null
+++ b/pkgs/applications/science/math/fricas/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, sbcl, libX11, libXpm, libICE, libSM, libXt, libXau, libXdmcp }:
+
+stdenv.mkDerivation rec {
+  name = "fricas-1.2.2";
+
+  src = fetchurl {
+    url    = "http://sourceforge.net/projects/fricas/files/fricas/1.2.2/${name}-full.tar.bz2";
+    sha256 = "87db64a1fd4211f3b776793acea931b4271d2e7a28396414c7d7397d833defe1";
+  };
+
+  buildInputs = [ sbcl libX11 libXpm libICE libSM libXt libXau libXdmcp ];
+
+  dontStrip = true;
+
+  meta = with stdenv.lib; {
+    description = "Fricas CAS";
+    homepage    = http://fricas.sourceforge.net/;
+    license     = "bsd";
+    platforms   = platforms.all;
+  };
+}
