From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] parity: init at 1.6.4
Date: Tue, 28 Mar 2017 01:02:37 +0000
Message-ID: <24396.patch.38f1533b0a6d@nixpkgs.nixlore.dev>
In-Reply-To: <24396@nixpkgs.nixlore.dev>
References: <24396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24396/commits/38f1533b0a6d0c3f0fd745ec50aa8ef436188da9
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/parity.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/applications/altcoins/parity.nix

diff --git a/pkgs/applications/altcoins/parity.nix b/pkgs/applications/altcoins/parity.nix
new file mode 100644
index 000000000000..d2699708b2e2
--- /dev/null
+++ b/pkgs/applications/altcoins/parity.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, rustPlatform
+, pkgconfig, perl, openssl, libudev }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "parity-${version}";
+  version = "1.6.4";
+
+  src = fetchFromGitHub {
+    owner = "paritytech";
+    repo = "parity";
+    rev = "1164193019243b76ca4a90e6feff83367bee311e";
+    sha256 = "198zjacipi7rljb533pcswxf50jdapgxavfx9c4nanpb2js496c3";
+  };
+
+  depsSha256 = "001765dqvrjb07vj3sh3r8lqwmgkbkkcp86n713l8qxa7qnsjddj";
+
+  buildInputs = [ perl openssl libudev ];
+  nativeBuildInputs = [ pkgconfig ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Fast, light, robust Ethereum implementation, written in Rust";
+    homepage = https://github.com/paritytech/parity;
+    maintainers = [ maintainers.mkoenig ];
+    inherit version;
+  };
+}
