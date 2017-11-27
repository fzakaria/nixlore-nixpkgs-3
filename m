From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drake-factual: init at 1.0.3
Date: Mon, 27 Nov 2017 19:02:38 +0000
Message-ID: <32121.patch.2b5cad31121c@nixpkgs.nixlore.dev>
In-Reply-To: <32121@nixpkgs.nixlore.dev>
References: <32121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32121/commits/2b5cad31121c513bd68b92db8a7d2a35a55f2e41
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/drake-factual/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/drake-factual/default.nix

diff --git a/pkgs/development/tools/build-managers/drake-factual/default.nix b/pkgs/development/tools/build-managers/drake-factual/default.nix
new file mode 100644
index 000000000000..83e714719443
--- /dev/null
+++ b/pkgs/development/tools/build-managers/drake-factual/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, leiningen, jdk, which, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "drake";
+  numVersion = "1.0.3";
+  version = "v${numVersion}";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "Factual";
+    rev = version;
+    sha256 = "0sm8ghw9x7ba05q6c2gx1my46xigw0a0djjdlrqni2jj3pf0v27w";
+  };
+
+  buildInputs = [ leiningen ];
+  propagatedBuildInputs = [ jdk which ];
+
+  patchPhase = ''
+    sed -i -e "1d" bin/drake
+  '';
+
+  buildPhase = ''
+    chmod +x bin/drake
+    sed -ie '/:main drake.core/a \ \ :local-repo ".m2"' project.clj
+    bin/drake --version
+    mkdir $out
+    mkdir $out/target
+    mkdir $out/bin
+    export DRAKE_HOME=$out
+    mv bin/drake $out/bin
+    mv target/drake-${numVersion}.jar $out/target
+  '';
+
+  phases = [ "unpackPhase" "patchPhase" "configurePhase" "buildPhase" "checkPhase"];
+
+  meta = with stdenv; {
+    description = "a simple-to-use, extensible, text-based data workflow tool that organizes command execution around data and its dependencies";
+    homepage = https://github.com/Factual/drake;
+    license = licenses.epl;
+    platforms = lib.platforms.linux;
+    maintainers = with maintainers; [ rybern ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3051f6826963..fc5998b350b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7238,6 +7238,8 @@ with pkgs;
 
   drake = callPackage ../development/tools/build-managers/drake { };
 
+  drake-factual = callPackage ../development/tools/build-managers/drake-factual { };
+
   drush = callPackage ../development/tools/misc/drush { };
 
   editorconfig-core-c = callPackage ../development/tools/misc/editorconfig-core-c { };
