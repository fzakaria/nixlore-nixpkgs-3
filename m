From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] styx: init at 0.1.0
Date: Fri, 07 Oct 2016 06:25:48 +0000
Message-ID: <19318.patch.3cc8f2108609@nixpkgs.nixlore.dev>
In-Reply-To: <19318@nixpkgs.nixlore.dev>
References: <19318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19318/commits/3cc8f2108609706c35a5175b5e32db82000aeea9
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/styx/default.nix | 43 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/misc/styx/default.nix

diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
new file mode 100644
index 000000000000..e44efc0f16d8
--- /dev/null
+++ b/pkgs/applications/misc/styx/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, caddy, asciidoctor }:
+
+stdenv.mkDerivation rec {
+  name    = "styx-${version}";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner  = "styx-static";
+    repo   = "styx";
+    rev    = "v${version}";
+    sha256 = "0lz6mfawschfjg4mvfsqz9dv884x2lcg787zjdlnhdi5yqmjx29r";
+  };
+
+  server = caddy.bin;
+
+  nativeBuildInputs = [ asciidoctor ];
+
+  setSourceRoot = "cd styx-*/src; export sourceRoot=`pwd`";
+
+  installPhase = ''
+    mkdir $out
+    install -D -m 777 $sourceRoot/styx.sh $out/bin/styx
+
+    mkdir -p $out/share/styx
+    cp -r $sourceRoot/sample $out/share/styx
+
+    mkdir -p $out/share/doc/styx
+    asciidoctor $sourceRoot/doc/manual.doc -o $out/share/doc/styx/index.html
+
+    substituteAllInPlace $out/bin/styx
+    substituteAllInPlace $out/share/styx/sample/templates/feed.nix
+    substituteAllInPlace $out/share/doc/styx/index.html
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Nix based static site generator";
+    maintainers = with maintainers; [ ericsagnes ];
+    homepage = https://styx-static.github.io/styx-site/;
+    downloadPage = https://github.com/styx-static/styx/;
+    platforms = platforms.all;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cc70de14e7e..456f64998bee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14315,6 +14315,8 @@ in
 
   ssvnc = callPackage ../applications/networking/remote/ssvnc { };
 
+  styx = callPackage ../applications/misc/styx { };
+
   tecoc = callPackage ../applications/editors/tecoc { };
 
   viber = callPackage ../applications/networking/instant-messengers/viber { };
