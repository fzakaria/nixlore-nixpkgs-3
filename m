From: "Manfred Endres" <manfred.endres@tslarusso.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gdub: init at 0.2.0
Date: Fri, 20 Mar 2020 10:31:14 +0000
Message-ID: <82989.patch.49e8ce13eae7@nixpkgs.nixlore.dev>
In-Reply-To: <82989@nixpkgs.nixlore.dev>
References: <82989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82989/commits/49e8ce13eae70c8fb198710a535fa4c4631ad01b
X-GitHub-Login: Larusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../tools/build-managers/gdub/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/gdub/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1967e7bee86f..a5071b0ce2cd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4825,6 +4825,11 @@
     githubId = 55911173;
     name = "Gwendolyn Quasebarth";
   };
+  larusso = {
+    email = "manfred.endres@tslarusso.de";
+    github = "larusso";
+    name = "Manfred Endres";
+  };
   lasandell = {
     email = "lasandell@gmail.com";
     github = "lasandell";
diff --git a/pkgs/development/tools/build-managers/gdub/default.nix b/pkgs/development/tools/build-managers/gdub/default.nix
new file mode 100644
index 000000000000..f8e0bc1ffb56
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gdub/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, makeWrapper, ... }:
+
+stdenv.mkDerivation rec {
+  pname = "gdub";
+  version = "0.2.0";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitHub {
+    owner = "dougborg";
+    repo = "gdub";
+    rev = "v${version}";
+    sha256 = "0ddb5y5n02ajj7n07i8a6v833w67ls9adasvl9zwn73s98fg2w8j";
+  };
+
+  preferLocalBuild = true;
+  dontBuild = true;
+
+  phases = "installPhase";
+
+  installPhase = ''
+    outdir=$out/share/gdub/bin
+    mkdir -p $outdir
+    cp -r $src/bin/gw $outdir
+    chmod +x $outdir/gw
+    makeWrapper $outdir/gw $out/bin/gw \
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A gradlew / gradle wrapper.";
+    homepage = "https://www.gdub.rocks/";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [maintainers.larusso];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fc30afcfbaa..0eeeb92f9086 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11459,6 +11459,7 @@ in
   gradle_4 = gradle_4_10;
   gradle_5 = res.gradleGen.gradle_5_6;
   gradle_6 = res.gradleGen.gradle_6_7;
+  gdub = callPackage ../development/tools/build-managers/gdub { };
 
   gperf = callPackage ../development/tools/misc/gperf { };
   # 3.1 changed some parameters from int to size_t, leading to mismatches.
