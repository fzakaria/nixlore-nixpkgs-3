From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] languagetool: init at 3.5
Date: Wed, 05 Oct 2016 05:58:39 +0000
Message-ID: <19244.patch.9c490f9428d9@nixpkgs.nixlore.dev>
In-Reply-To: <19244@nixpkgs.nixlore.dev>
References: <19244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19244/commits/9c490f9428d9d7c8e78ededa817156b9f1a5f12c
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/languagetool/default.nix | 31 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/text/languagetool/default.nix

diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
new file mode 100644
index 000000000000..44605523529c
--- /dev/null
+++ b/pkgs/tools/text/languagetool/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchurl, unzip, jdk }:
+
+stdenv.mkDerivation rec {
+  pname = "LanguageTool";
+  version = "3.5";
+  name = pname + "-" + version;
+  src = fetchurl {
+    url = "https://www.languagetool.org/download/${name}.zip";
+    sha256 = "1axw8fqg2wlkmv45s71q5pg44sg1s06szpkjhyscy704i7d2jc34";
+  };
+  buildInputs = [ unzip jdk ];
+  installPhase =
+  ''
+    mkdir -p $out/{bin,share}
+    mv * $out/share/.
+    for lt in languagetool{,-commandline,-server};do
+    cat > $out/bin/$lt <<EXE
+    #!${stdenv.shell}
+    ${jdk}/bin/java -cp $out/share/ -jar $out/share/$lt.jar $@
+    EXE
+    chmod +x $out/bin/$lt
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://languagetool.org";
+    license = licenses.lgpg21Plus;
+    maintainers = with maintainers; [ edwtjo ];
+    descrption = "A proofreading program for English, French German, Polish, and more";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2017f6e4faec..851afb470ca1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -863,6 +863,8 @@ in
 
   kapacitor = callPackage ../servers/monitoring/kapacitor { };
 
+  languagetool = callPackage ../tools/text/languagetool {  };
+
   long-shebang = callPackage ../misc/long-shebang {};
 
   mathics = pythonPackages.mathics;
