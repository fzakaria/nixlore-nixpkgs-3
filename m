From: "Jesse Wattenbarger" <jwatt@broken.watch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dasm: init at 2.20.13
Date: Wed, 08 Apr 2020 17:12:44 +0000
Message-ID: <84739.patch.1047289d44da@nixpkgs.nixlore.dev>
In-Reply-To: <84739@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739/commits/1047289d44da20b32ca05337948da5e5cd806920
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dasm/default.nix | 33 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/compilers/dasm/default.nix

diff --git a/pkgs/development/compilers/dasm/default.nix b/pkgs/development/compilers/dasm/default.nix
new file mode 100644
index 000000000000..914e95d43ffb
--- /dev/null
+++ b/pkgs/development/compilers/dasm/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+	pname = "dasm";
+	version = "2.20.13";
+
+	src = fetchFromGitHub {
+		owner = "dasm-assembler";
+		repo = "dasm";
+		rev = version;
+		sha256 = "1nr4kvw42vyc6i4p1c06jlih11rhbjjxc27dc7cx5qj635xf4jcf";
+	};
+
+	configurePhase = false;
+	installPhase = ''
+		mkdir -p $out/bin
+		install bin/* $out/bin
+	'';
+
+	preCheck = ''
+		patchShebangs ./tests/
+	'';
+
+	checkTarget = "tests";
+
+	meta = with stdenv.lib; {
+		homepage = "https://dasm-assembler.github.io";
+		description = "Assembler for 6502 and other 8-bit microprocessors";
+		license = licenses.gpl2;
+		maintainers = [ maintainers.jwatt ];
+		platforms = platforms.all;
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5daa40724f7e..145e393ebafe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8067,6 +8067,8 @@ in
 
   scry = callPackage ../development/tools/scry {};
 
+  dasm = callPackage ../development/compilers/dasm/default.nix { };
+
   dbmate = callPackage ../development/tools/database/dbmate { };
 
   devpi-client = python3Packages.callPackage ../development/tools/devpi-client {};
