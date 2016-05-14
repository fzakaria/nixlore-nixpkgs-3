From: "Marc Scholten" <marc@pedigital.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpp: init at 0.7.1
Date: Sat, 14 May 2016 23:12:14 +0000
Message-ID: <15468.patch.74de7b1d0065@nixpkgs.nixlore.dev>
In-Reply-To: <15468@nixpkgs.nixlore.dev>
References: <15468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15468/commits/74de7b1d0065a82dd3366d7e994bc6a135322915
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fpp/default.nix | 35 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/fpp/default.nix

diff --git a/pkgs/tools/misc/fpp/default.nix b/pkgs/tools/misc/fpp/default.nix
new file mode 100644
index 000000000000..c5325e59aca7
--- /dev/null
+++ b/pkgs/tools/misc/fpp/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, bzip2, python27Full, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  version = "0.7.1";
+  name = "fpp-${version}";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "PathPicker";
+    rev = version;
+    sha256 = "1mfyr9k5s3l1sg3c9vlyiqg8n1wwppzb981az2xaxqyk95wwl1sa";
+    name = "fpp-${version}";
+  };
+
+  buildInputs = [ bzip2 makeWrapper ];
+
+  buildPhase = ''
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mv "fpp" "src" "$out"
+
+    sed -i "s+PYTHONCMD=\"python\"+PYTHONCMD=\"${python27Full}/bin/python\"+g" "$out/fpp"
+
+    ln -s "$out/fpp" "$out/bin/fpp"
+  '';
+
+  meta = {
+    description = "CLI program that accepts piped input and presents files for selection";
+    homepage = https://facebook.github.io/PathPicker/;
+    license = stdenv.lib.licenses.bsd3;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c1bcd6ad417..4bbc7cf9574b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -785,6 +785,8 @@ in
 
   fop = callPackage ../tools/typesetting/fop { };
 
+  fpp = callPackage ../tools/misc/fpp { };
+
   fsmark = callPackage ../tools/misc/fsmark { };
 
   fzf = goPackages.fzf.bin // { outputs = [ "bin" ]; };
