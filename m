From: "Vanessa McHale" <vanessa.mchale@reconfigure.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init specdris at 2017-11-11
Date: Sat, 11 Nov 2017 23:23:12 +0000
Message-ID: <31544.patch.79000f7ec133@nixpkgs.nixlore.dev>
In-Reply-To: <31544@nixpkgs.nixlore.dev>
References: <31544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31544/commits/79000f7ec133875315dd7c56078f1c7b36e228f1
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/specdris.nix | 43 +++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/idris-modules/specdris.nix

diff --git a/pkgs/development/idris-modules/specdris.nix b/pkgs/development/idris-modules/specdris.nix
new file mode 100644
index 000000000000..e6ca49aa489a
--- /dev/null
+++ b/pkgs/development/idris-modules/specdris.nix
@@ -0,0 +1,43 @@
+{ build-idris-package
+, fetchgit
+, prelude
+, base
+, effects
+, lib
+, idris
+}:
+
+let
+  date = "2017-11-11";
+in
+build-idris-package {
+  name = "specdris-${date}";
+
+  src = fetchgit {
+    url = "https://github.com/pheymann/specdris";
+    rev = "88b80334b8e0b6601324e2410772d35022fc8eaa";
+    sha256 = "4813c4be1d4c3dd1dad35964b085f83cf9fb44b16824257c72b468d4bafd0e4f";
+  };
+
+  propagatedBuildInputs = [ prelude base effects ];
+
+  buildPhase = ''
+    ${idris}/bin/idris --build specdris.ipkg
+  '';
+
+  checkPhase = ''
+      cd test/
+      ${idris}/bin/idris --testpkg test.ipkg
+      cd ../
+    '';
+
+  installPhase = ''
+    ${idris}/bin/idris --install specdris.ipkg --ibcsubdir $IBCSUBDIR
+  '';
+
+  meta = {
+    description = "A testing library for Idris";
+    homepage = https://github.com/pheymann/specdris;
+    license = lib.licenses.mit;
+  };
+}
