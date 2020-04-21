From: "B. Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tiv: init at 2020-04-09
Date: Tue, 21 Apr 2020 17:03:44 +0000
Message-ID: <85697.patch.06034e9109d0@nixpkgs.nixlore.dev>
In-Reply-To: <85697@nixpkgs.nixlore.dev>
References: <85697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85697/commits/06034e9109d090ae25f2ee7a8de0c42da4282c1e
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tiv/default.nix | 32 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/tiv/default.nix

diff --git a/pkgs/tools/misc/tiv/default.nix b/pkgs/tools/misc/tiv/default.nix
new file mode 100644
index 000000000000..541483057432
--- /dev/null
+++ b/pkgs/tools/misc/tiv/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, pkgs, fetchFromGitHub }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "tiv-${version}";
+  version = "2020-04-09";
+
+  src = fetchFromGitHub {
+    owner = "stefanhaustein";
+    repo = "TerminalImageViewer";
+    rev = "f78b65c1f375e688c7500f644a1766e48b783933";
+    sha256 = "055qf1fpapvrckkwlx1zsy1z4dyr87zjj79l7z6vh7d54fs4alpv";
+  };
+
+  nativeBuildInputs = with pkgs; [gnumake gcc];
+  buildInputs = with pkgs; [imagemagick];
+  phases = ["unpackPhase" "buildPhase" "installPhase"];
+  buildPhase = ''make -C src/main/cpp'';
+  installPhase = ''
+    mkdir -p "$out/bin/"
+    cp -a src/main/cpp/tiv "$out/bin/"
+  '';
+
+  meta = {
+    license = licenses.asl20;
+    homepage = "https://github.com/stefanhaustein/TerminalImageViewer";
+    description = "Small C++ program to display images in a (modern) terminal using RGB ANSI codes and unicode 4x8 block graphic characters.";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 763e52439179..450f0145c5d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22827,6 +22827,8 @@ in
 
   tipp10 = qt5.callPackage ../applications/misc/tipp10 { };
 
+  tiv = callPackage ../tools/misc/tiv { };
+
   tixati = callPackage ../applications/networking/p2p/tixati { };
 
   tkcvs = callPackage ../applications/version-management/tkcvs { };
