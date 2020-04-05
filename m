From: "Ivar" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hactool: init at 1.3.2
Date: Sun, 05 Apr 2020 20:10:46 +0000
Message-ID: <84390.patch.bd9d14878c4d@nixpkgs.nixlore.dev>
In-Reply-To: <84390@nixpkgs.nixlore.dev>
References: <84390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84390/commits/bd9d14878c4d933bc052e485da05ee2fa6380ae4
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/hactool/default.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/compression/hactool/default.nix

diff --git a/pkgs/tools/compression/hactool/default.nix b/pkgs/tools/compression/hactool/default.nix
new file mode 100644
index 000000000000..6ad31a4024a1
--- /dev/null
+++ b/pkgs/tools/compression/hactool/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "hactool";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "SciresM";
+    repo = pname;
+    rev = version;
+    sha256 = "19sn91xm72sl05rj918vihm1g8a7bp03mw397japiq3x6jfd6n14";
+  };
+
+  preBuild = ''
+    mv config.mk.template config.mk
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv hactool $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/SciresM/hactool";
+    description = "A tool to view information about, decrypt, and extract common file formats for the Nintendo Switch";
+    license = licenses.isc;
+    maintainers = with maintainers; [ ivar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf92cae7a6ac..d9549dad91bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26134,6 +26134,8 @@ in
 
   zopfli = callPackage ../tools/compression/zopfli { };
 
+  hactool = callPackage ../tools/compression/hactool { };
+
   myEnvFun = callPackage ../misc/my-env {
     inherit (stdenv) mkDerivation;
   };
