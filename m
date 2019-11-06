From: "Azulinho" <mail@azulinho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gripgen: init at 0.8
Date: Wed, 06 Nov 2019 13:51:58 +0000
Message-ID: <72893.patch.125615b37886@nixpkgs.nixlore.dev>
In-Reply-To: <72893@nixpkgs.nixlore.dev>
References: <72893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72893/commits/125615b3788616e9ebfcc62d28a2511496ac639b
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gripgen/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/text/gripgen/default.nix

diff --git a/pkgs/tools/text/gripgen/default.nix b/pkgs/tools/text/gripgen/default.nix
new file mode 100644
index 000000000000..3ba5236590f4
--- /dev/null
+++ b/pkgs/tools/text/gripgen/default.nix
@@ -0,0 +1,25 @@
+{ boost, catch2, cmake, fetchFromGitHub, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "gripgen";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "sc0ty";
+    repo = "grip";
+    rev = "v${version}";
+    sha256 = "0bkqarylgzhis6fpj48qbifcd6a26cgnq8784hgnm707rq9kb0rx";
+  };
+
+  buildInputs = [ boost catch2 ];
+  nativeBuildInputs = [ cmake ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/sc0ty/grip/";
+    description = "Indexed grep - fast search (grep like) in huge stack of files.";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0a6b21a1621..73a1c04d1312 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1774,6 +1774,8 @@ in
 
   gringo = callPackage ../tools/misc/gringo { };
 
+  gripgen = callPackage ../tools/text/gripgen { };
+
   grobi = callPackage ../tools/X11/grobi { };
 
   gscan2pdf = callPackage ../applications/graphics/gscan2pdf { };
