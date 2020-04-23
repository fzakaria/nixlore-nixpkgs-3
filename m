From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bat-extras: init at 20200408
Date: Thu, 23 Apr 2020 01:49:52 +0000
Message-ID: <85836.patch.4a182f9947ff@nixpkgs.nixlore.dev>
In-Reply-To: <85836@nixpkgs.nixlore.dev>
References: <85836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85836/commits/4a182f9947ff8bc08c899be6738cfabb16b79f3a
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bat-extras/default.nix | 63 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/tools/misc/bat-extras/default.nix

diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
new file mode 100644
index 000000000000..7e1c229a24c5
--- /dev/null
+++ b/pkgs/tools/misc/bat-extras/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchFromGitHub, bash, less, makeWrapper, ncurses, bat, ripgrep
+, withShFmt ? true, shfmt
+, withPrettier ? true, nodePackages
+, withClangTools ? true, clang-tools
+, withRustFmt ? true, rustfmt
+, withEntr ? true, entr
+}:
+
+stdenv.mkDerivation rec {
+  pname   = "bat-extras";
+  version = "20200408";
+
+  src = fetchFromGitHub {
+    owner  = "eth-p";
+    repo   = pname;
+    rev    = "v${version}";
+    sha256 = "184d5rwasfpgbj2k98alg3wy8jmzna2dgfik98w2a297ky67s51v";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ bash makeWrapper ] ++ stdenv.lib.optional withShFmt shfmt;
+
+  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
+
+  buildPhase = ''
+    patchShebangs test.sh
+    patchShebangs .test-framework/bin/best.sh
+
+    chmod u+x .test-framework/lib/print_util.sh
+    wrapProgram .test-framework/lib/print_util.sh \
+      --prefix PATH : "${ncurses}/bin" \
+
+    bash ./build.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/* $out/bin
+
+    substituteInPlace $out/bin/batgrep \
+      --replace '$PAGER' '${less}/bin/less'
+
+    substituteInPlace $out/bin/batwatch \
+      --replace '$PAGER' '${less}/bin/less'
+
+    wrapProgram $out/bin/batwatch \
+      ${stdenv.lib.optionalString withEntr "--prefix PATH ':' '${entr}/bin'"}
+
+    wrapProgram $out/bin/prettybat \
+      ${stdenv.lib.optionalString withClangTools "--prefix PATH ':' '${clang-tools}/bin'"} \
+      ${stdenv.lib.optionalString withPrettier "--prefix PATH ':' '${nodePackages.prettier}/bin'"} \
+      ${stdenv.lib.optionalString withRustFmt "--prefix PATH ':' '${rustfmt}/bin'"} \
+      ${stdenv.lib.optionalString withShFmt "--prefix PATH ':' '${shfmt}/bin'"}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Bash scripts that integrate bat with various command line tools";
+    homepage    = "https://github.com/eth-p/bat-extras";
+    license     = with licenses; [ mit ];
+    maintainers = with maintainers; [ bbigras ];
+    platforms   = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61d537441a94..d7bcaada15e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1170,6 +1170,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  bat-extras = callPackage ../tools/misc/bat-extras { };
+
   bc = callPackage ../tools/misc/bc { };
 
   bdf2psf = callPackage ../tools/misc/bdf2psf { };
