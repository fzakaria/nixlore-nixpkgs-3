From: "Victor Sannier" <victor.sannier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] htp: init at 1.19
Date: Sun, 27 Dec 2026 14:52:45 +0000
Message-ID: <608082.patch.d7f1ca288414@nixpkgs.nixlore.dev>
In-Reply-To: <608082@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082/commits/d7f1ca2884148f7dce33470b58a3e29c6be85138
X-GitHub-Login: vsannier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227145245.YAwAjuF2Pg4I5qx-IMXCmV7OrijXcMmniXWFTyO1cdQ@z>

---
 pkgs/by-name/ht/htp/package.nix | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ht/htp/package.nix

diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
new file mode 100644
index 000000000000..a274212ea925
--- /dev/null
+++ b/pkgs/by-name/ht/htp/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  runCommand,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "htp";
+  version = "1.19";
+
+  src = fetchurl {
+    url = "https://downloads.sourceforge.net/project/htp/htp/${finalAttrs.version}/htp-${finalAttrs.version}.tar.gz";
+    hash = "sha256-GQAiJW3CslKKCvSiypJOJhIzHK9LAxUBGhp7HcS/IU0=";
+  };
+
+  enableParallelBuilding = true;
+
+  buildPhase = ''
+    runHook preBuild
+    make -j$NIX_BUILD_CORES src/htp
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    make check
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    make install-bin prefix=$out
+    runHook postInstall
+  '';
+
+  passthru.tests.smoke = runCommand "${finalAttrs.pname}-smoke" { } ''
+    touch htp.def
+    echo '<html><body>hello</body></html>' > in.html
+    ${lib.getExe finalAttrs.finalPackage} -quiet -nodepend in.html out.html
+    grep -q '<html><body>hello</body></html>' out.html
+    touch $out
+  '';
+
+  meta = {
+    description = "HTML pre-processor";
+    homepage = "https://htp.sourceforge.net/";
+    license = lib.licenses.clArtistic;
+    mainProgram = "htp";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.vsannier ];
+  };
+})
