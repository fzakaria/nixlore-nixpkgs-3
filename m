From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multi-ghc-travis: init at git-2015-11-04
Date: Mon, 30 Nov 2015 01:38:07 +0000
Message-ID: <11352.patch.bc698428aa75@nixpkgs.nixlore.dev>
In-Reply-To: <11352@nixpkgs.nixlore.dev>
References: <11352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11352/commits/bc698428aa75a35837fa8b12c2ff6eaffe42528c
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell/multi-ghc-travis/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/tools/haskell/multi-ghc-travis/default.nix

diff --git a/pkgs/development/tools/haskell/multi-ghc-travis/default.nix b/pkgs/development/tools/haskell/multi-ghc-travis/default.nix
new file mode 100644
index 000000000000..a8fa950c98d8
--- /dev/null
+++ b/pkgs/development/tools/haskell/multi-ghc-travis/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, ghc, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "multi-ghc-travis-${version}";
+  version = "git-2015-11-04";
+
+  buildInputs = [ ghc ];
+
+  src = fetchFromGitHub {
+    owner = "hvr";
+    repo = "multi-ghc-travis";
+    rev = "4c288937ff8b80f6f1532609f9920912856dc3ee";
+    sha256 = "0978k81by403in7iq7ia4hsfwlvaalnjqyh3ihwyw8822a5gm8y9";
+  };
+
+  patchPhase = ''
+    substituteInPlace make_travis_yml.hs --replace "make_travis_yml.hs" "multi-ghc-travis"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ghc -O --make make_travis_yml.hs -o $out/bin/multi-ghc-travis
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Generate .travis.yml for multiple ghc versions";
+    homepage = "https://github.com/hvr/multi-ghc-travis";
+    license = licenses.free;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe8cc7d41806..68cbdffa6e4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5736,6 +5736,8 @@ let
 
   mk = callPackage ../development/tools/build-managers/mk { };
 
+  multi-ghc-travis = callPackage ../development/tools/haskell/multi-ghc-travis { };
+
   neoload = callPackage ../development/tools/neoload {
     licenseAccepted = (config.neoload.accept_license or false);
     fontsConf = makeFontsConf {
