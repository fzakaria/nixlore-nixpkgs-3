From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [PENDING] racerd: init at 0.1.1
Date: Tue, 12 Jan 2016 11:08:34 +0000
Message-ID: <12330.patch.daff246525bc@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330/commits/daff246525bc54260b5d4d510ca4391fa2fa6684
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/racerd/default.nix | 37 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/racerd/default.nix

diff --git a/pkgs/development/tools/racerd/default.nix b/pkgs/development/tools/racerd/default.nix
new file mode 100644
index 000000000000..b8f1dd45bf67
--- /dev/null
+++ b/pkgs/development/tools/racerd/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchgit, rustPlatform, makeWrapper }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "racerd-2016-01-12";
+
+  src = fetchgit {
+    url = "git://github.com/jwilm/racerd.git";
+    rev = "57c9b09ef87d64c0221790d8bcc716014f926ea2";
+    sha256 = "5d078b5827f5023cea18282cbbf09976104b8cd25fc0e6933f4cb8cbedd063b3";
+  };
+
+
+  depsSha256 = "00j0b5i17piyfynz16b9s0z4n6rh2qkhicqdz7b5k5k0az4rxc1x";
+
+  buildInputs = [ makeWrapper ];
+
+  preCheck = ''
+    export RUST_SRC_PATH="${rustc.src}/src"
+  '';
+
+  checkPhase = '' echo nope '';
+
+  installPhase = ''
+    mkdir -p $out/lib/ycmd/third_party/racerd/target/release/
+    cp -p target/release/racerd $out/lib/ycmd/third_party/racerd/target/release/
+    wrapProgram $out/lib/ycmd/third_party/racerd/target/release/racerd --set RUST_SRC_PATH "${rustc.src}/src"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "JSON/HTTP Server based on racer for adding Rust support to editors and IDEs";
+    homepage = "https://github.com/jwilm/racerd";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c1bcd6ad417..3631d514353d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5644,6 +5644,8 @@ in
 
   racket = callPackage ../development/interpreters/racket { };
 
+  racerd = callPackage ../development/tools/racerd { };
+
   rakudo = callPackage ../development/interpreters/rakudo { };
 
   rascal = callPackage ../development/interpreters/rascal { };
