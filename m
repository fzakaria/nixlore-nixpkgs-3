From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svgbobrus: init at 2017-08-29
Date: Fri, 01 Sep 2017 11:24:41 +0000
Message-ID: <28819.patch.b816c49dd4b2@nixpkgs.nixlore.dev>
In-Reply-To: <28819@nixpkgs.nixlore.dev>
References: <28819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28819/commits/b816c49dd4b27c995a9ce8ae4e80674bde716b4f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/svgbobrus/default.nix | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/svgbobrus/default.nix

diff --git a/pkgs/applications/misc/svgbobrus/default.nix b/pkgs/applications/misc/svgbobrus/default.nix
new file mode 100644
index 000000000000..46017d0e8326
--- /dev/null
+++ b/pkgs/applications/misc/svgbobrus/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+with rustPlatform;
+
+let
+  rev = "ab1c44b49657e856ab7e03e6c80c6972206504da";
+in
+buildRustPackage rec {
+  name = "svgbob";
+  name = "svgbobrus";
+  version = "29-08-2017";
+
+  src = fetchFromGitHub {
+    owner = "ivanceras";
+    repo = "svgbobrus";
+    inherit rev;
+    sha256 = "1bbh6inrif2y8159j4y1nvnrcf3fscrhb3zrshfms4847pms42cs";
+  };
+
+  depsSha256 = "1zd1wbx8ix4722r5j2w8293h90s0lyp1ia8ax9198ilpivbhm5ns";
+
+  sourceRoot = "${name}-${rev}-src/svgbob_cli";
+
+  dontPatchELF = true;
+
+  meta = with stdenv.lib; {
+    description = "Convert your ascii diagram scribbles into happy little SVG";
+    homepage = https://github.com/ivanceras/svgbobrus;
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b595c943114..cea2cc75debf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6674,6 +6674,8 @@ with pkgs;
 
   svg2tikz = python27Packages.svg2tikz;
 
+  svgbob = callPackage ../applications/misc/svgbobrus { };
+
   pyrex = pyrex095;
 
   pyrex095 = callPackage ../development/interpreters/pyrex/0.9.5.nix { };
