From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: init at 0.0.14
Date: Wed, 30 Oct 2019 10:47:22 +0000
Message-ID: <72291.patch.b9a16c2fa260@nixpkgs.nixlore.dev>
In-Reply-To: <72291@nixpkgs.nixlore.dev>
References: <72291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72291/commits/b9a16c2fa2605605cdc3ac999b2fa2fe9c433855
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/delta/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  4 ++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/text/delta/default.nix

diff --git a/pkgs/tools/text/delta/default.nix b/pkgs/tools/text/delta/default.nix
new file mode 100644
index 000000000000..ee4d497ecd7b
--- /dev/null
+++ b/pkgs/tools/text/delta/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, rustPlatform, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "delta";
+  version = "0.0.14";
+
+  src = fetchFromGitHub {
+    owner = "dandavison";
+    repo = pname;
+    rev = version;
+    sha256 = "11kjxa39mqdd9jh969ibxd0nlp9bacj2fm4cj6sk4gp6xf7gv90h";
+  };
+
+  cargoSha256 = "1888bvkpalfcw9bc9zmf9bmil6x35l9ia31x6mx1h2dvrfpw3bb1";
+
+  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
+
+  meta = with stdenv.lib; {
+    description = "A syntax-highlighting pager for git";
+    homepage = https://github.com/dandavison/delta;
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ davidtwco ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e55313d9fe1..1de25f473b03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2627,6 +2627,10 @@ in
 
   deer = callPackage ../shells/zsh/zsh-deer { };
 
+  delta = callPackage ../tools/text/delta {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   detox = callPackage ../tools/misc/detox { };
 
   devilspie2 = callPackage ../applications/misc/devilspie2 {
