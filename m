From: "Pascal Hertleif" <pascal@technocreatives.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-flamegraph: init at 0.1.13
Date: Wed, 10 Jul 2019 12:34:14 +0000
Message-ID: <64567.patch.1c9843dd3e2e@nixpkgs.nixlore.dev>
In-Reply-To: <64567@nixpkgs.nixlore.dev>
References: <64567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64567/commits/1c9843dd3e2ebf95b2bb7605c63afb8387be2560
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/cargo-flamegraph/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/cargo-flamegraph/default.nix

diff --git a/pkgs/development/tools/cargo-flamegraph/default.nix b/pkgs/development/tools/cargo-flamegraph/default.nix
new file mode 100644
index 000000000000..442035d0f5f8
--- /dev/null
+++ b/pkgs/development/tools/cargo-flamegraph/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, rustPlatform
+, Security
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-flamegraph";
+  version = "0.1.13";
+
+  src = fetchFromGitHub {
+    owner = "ferrous-systems";
+    repo = "flamegraph";
+    rev = version;
+    sha256 = "1s0jnj78fqz5hlgq656rr2s9ykmia51b89iffadiw6c2aw4fhv1a";
+  };
+
+  cargoSha256 = "0kmw2n4j5bisac0bv3npbwfz2z00ncd6w8ichwaz5hac5mi1a72f";
+
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [
+    Security
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Easy flamegraphs for Rust projects and everything else, without Perl or pipes <3";
+    homepage = https://github.com/ferrous-systems/flamegraph;
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ killercup ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45b72d011d20..6c6c5c236ac4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8054,6 +8054,10 @@ in
     inherit (darwin) cf-private;
   };
 
+  cargo-flamegraph = callPackage ../development/tools/cargo-flamegraph {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix { };
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
