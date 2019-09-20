From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cascadia-code: init at 1909.16
Date: Fri, 20 Sep 2019 01:13:54 +0000
Message-ID: <69127.patch.daa00b557a41@nixpkgs.nixlore.dev>
In-Reply-To: <69127@nixpkgs.nixlore.dev>
References: <69127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69127/commits/daa00b557a41852c9d95de67e3cd347ae5e965ea
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/cascadia-code/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/data/fonts/cascadia-code/default.nix

diff --git a/pkgs/data/fonts/cascadia-code/default.nix b/pkgs/data/fonts/cascadia-code/default.nix
new file mode 100644
index 000000000000..b07d46a7d19b
--- /dev/null
+++ b/pkgs/data/fonts/cascadia-code/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "cascadia-code";
+  version = "1909.16";
+
+  src = fetchurl {
+    url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/Cascadia.ttf";
+    sha256 = "14qxvjhg1sswf3zssc4bkmjg5qy9k2md0zkhdq3zjh5w7wqmsj60";
+  };
+
+  dontUnpack = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp $src $out/share/fonts/truetype/Cascadia.ttf
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/microsoft/cascadia-code;
+    description = "A fun, new monospaced font that includes programming ligatures by Microsoft.";
+    license = licenses.ofl;
+    maintainers = with maintainers; [ eadwu ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81fae113b0a9..d3bfc63ce9ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16595,6 +16595,8 @@ in
 
   charis-sil = callPackage ../data/fonts/charis-sil { };
 
+  cascadia-code = callPackage ../data/fonts/cascadia-code { };
+
   cherry = callPackage ../data/fonts/cherry { };
 
   cnstrokeorder = callPackage ../data/fonts/cnstrokeorder {};
