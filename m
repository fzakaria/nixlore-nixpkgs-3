From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: init at 0.2.0
Date: Sat, 07 Sep 2019 18:34:22 +0000
Message-ID: <68279.patch.236980e7de0c@nixpkgs.nixlore.dev>
In-Reply-To: <68279@nixpkgs.nixlore.dev>
References: <68279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68279/commits/236980e7de0cfaf6eb0a5338c0f46923f39c9942
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 43 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/shells/nushell/default.nix

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
new file mode 100644
index 000000000000..3871be367d96
--- /dev/null
+++ b/pkgs/shells/nushell/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper
+, openssl
+, pkg-config
+}:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  pname = "nushell";
+  version = "0.2.0";
+  src = fetchFromGitHub {
+    owner = "nushell";
+    repo = "nushell";
+    rev = version;
+    sha256 = "0smk804g798pz6shpm78lg9zjsqjg4qj3hy8i4cmcj01q2mkmca6";
+  };
+
+  # a nightly compiler is required unless we use this cheat code.
+  RUSTC_BOOTSTRAP=1;
+
+  doCheck = false;
+
+  cargoSha256 = "0k987jf9l4ln0b12m17lbxy2rnkzliahhhpqhh5wxphpn874zks5";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ makeWrapper openssl ];
+
+  RUST_SRC_PATH = rustPlatform.rustcSrc;
+
+  # installPhase = ''
+  #   mkdir -p $out/bin
+  #   cp -p target/release/racerd $out/bin/
+  #   wrapProgram $out/bin/racerd --set-default RUST_SRC_PATH "$RUST_SRC_PATH"
+  # '';
+
+  meta = with stdenv.lib; {
+    description = "toto";
+    homepage = "https://github.com/nushell/nushell";
+    license = licenses.asl20;
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cab1ae328b0..57abb73df99b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16140,6 +16140,8 @@ in
 
   musl = callPackage ../os-specific/linux/musl { };
 
+  nushell = callPackage ../shells/nushell { };
+
   nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
              else unixtools.nettools;
 
