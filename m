From: "Victor Sannier" <victor.sannier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] htp: init at 1.19
Date: Sun, 27 Dec 2026 14:52:45 +0000
Message-ID: <608082.patch.894254a64cef@nixpkgs.nixlore.dev>
In-Reply-To: <608082@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082/commits/894254a64cefb0d4996f0f531bdcd1655892f389
X-GitHub-Login: vsannier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htp/package.nix | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ht/htp/package.nix

diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
new file mode 100644
index 000000000000..396d0280f513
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
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "htp-${finalAttrs.version}";
+
+  enableParallelBuilding = true;
+  makeFlags = [ "src/htp" ];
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
