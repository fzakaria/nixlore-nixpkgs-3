From: "Roger Mason" <rmason@mun.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add fricas, a computer algebra system
Date: Tue, 14 Jan 2014 12:43:35 +0000
Message-ID: <1520.patch.b65b349b2369@nixpkgs.nixlore.dev>
In-Reply-To: <1520@nixpkgs.nixlore.dev>
References: <1520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1520/commits/b65b349b2369fd19b0908f3ee5b2f0bd34034d47
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/fricas/default.nix           | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/applications/science/math/fricas/default.nix

diff --git a/pkgs/applications/science/math/fricas/default.nix b/pkgs/applications/science/math/fricas/default.nix
new file mode 100644
index 000000000000..a438fa5102f3
--- /dev/null
+++ b/pkgs/applications/science/math/fricas/default.nix
@@ -0,0 +1,22 @@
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
+  meta = {
+    description = "Fricas CAS";
+    homepage    = http://fricas.sourceforge.net/;
+    maintainers = stdenv.lib.maintainers.sprock;
+    platforms   = stdenv.lib.platforms.linux;
+    license     = stdenv.lib.license.bsd3;
+  };
+}
