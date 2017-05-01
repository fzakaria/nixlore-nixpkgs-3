From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bfg: init -> 1.12.15
Date: Mon, 01 May 2017 15:47:18 +0000
Message-ID: <25396.patch.b6ea570c9fa5@nixpkgs.nixlore.dev>
In-Reply-To: <25396@nixpkgs.nixlore.dev>
References: <25396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25396/commits/b6ea570c9fa5652b1aa89143c1a5fb6247114b69
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/bfg/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/version-management/bfg/default.nix

diff --git a/pkgs/applications/version-management/bfg/default.nix b/pkgs/applications/version-management/bfg/default.nix
new file mode 100644
index 000000000000..659d43f2c4bb
--- /dev/null
+++ b/pkgs/applications/version-management/bfg/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, fetchgit, sbt, jre, makeWrapper, bash }:
+
+stdenv.mkDerivation rec {
+  pname = "bfg-repo-cleaner";
+  version = "1.12.15";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "rtyley";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "0wxr16d86zkf1kz1qyz215jansydn09fmnikyc0hw98d5hn2apla";
+  };
+
+  buildInputs = [ jre sbt makeWrapper bash ];
+
+  buildPhase = ''
+    sbt bfg/assembly
+    '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/bfg
+    cp bfg/target/bfg-${version}-unknown.jar $out/share/bfg/bfg-${version}.jar
+    makeWrapper "${jre}/bin/java" "$out"/bin/bfg --add-flags "-jar $out/share/bfg/bfg-${version}.jar"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://rtyley.github.io/bfg-repo-cleaner";
+    description = "Fast removal of blobs in git repos like git-filter-branch";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.leenaars ];
+    platforms = platforms.all;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 353cbc4e375d..dc0c62d53cde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -638,6 +638,8 @@ with pkgs;
 
   bchunk = callPackage ../tools/cd-dvd/bchunk { };
 
+  bfg = callPackage ../applications/version-management/bfg { };
+
   bfr = callPackage ../tools/misc/bfr { };
 
   bibtool = callPackage ../tools/misc/bibtool { };
