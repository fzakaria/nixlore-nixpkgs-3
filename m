From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trezorencrypt: Initial package commit at 0.1.2
Date: Thu, 02 May 2019 15:33:01 +0000
Message-ID: <60774.patch.583bd73476b1@nixpkgs.nixlore.dev>
In-Reply-To: <60774@nixpkgs.nixlore.dev>
References: <60774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60774/commits/583bd73476b1122c185cb4b07607c0dafcc72e69
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trezorencrypt/default.nix | 33 +++++++++++++++++++++++
 pkgs/tools/misc/trezorencrypt/deps.nix    | 11 ++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/trezorencrypt/default.nix
 create mode 100644 pkgs/tools/misc/trezorencrypt/deps.nix

diff --git a/pkgs/tools/misc/trezorencrypt/default.nix b/pkgs/tools/misc/trezorencrypt/default.nix
new file mode 100644
index 000000000000..417b6d901f23
--- /dev/null
+++ b/pkgs/tools/misc/trezorencrypt/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name = "trezorencrypt-${version}";
+  version = "0.1.2";
+
+  # Fixes Cgo related build failures (see https://github.com/NixOS/nixpkgs/issues/25959 )
+  hardeningDisable = [ "fortify" ];
+
+  goPackagePath = "github.com/petrkr/trezorencrypt";
+
+  src = fetchFromGitHub {
+    owner  = "petrkr";
+    repo   = "trezorencrypt";
+    rev    = "v${version}";
+    sha256 = "0hp0p933af7z67biya9sb7136pm808pmp7ycnzlpyc0l7bi10jnq";
+  };
+
+  # Compile helper Askpass from debian cryptsetup package
+  postInstall = ''
+  gcc -pedantic -std=c99 $src/tools/askpass.c -o $bin/bin/trezor-askpass
+  '';
+
+  goDeps = ./deps.nix;
+
+  meta = with stdenv.lib; {
+    description = "Pipeline utlility to encrypt/decrypt values using TREZOR device";
+    homepage = https://www.github.com/petrkr/trezorencrypt;
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ petrkr ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/misc/trezorencrypt/deps.nix b/pkgs/tools/misc/trezorencrypt/deps.nix
new file mode 100644
index 000000000000..3c152bc12e53
--- /dev/null
+++ b/pkgs/tools/misc/trezorencrypt/deps.nix
@@ -0,0 +1,11 @@
+[
+  {
+    goPackagePath = "github.com/golang/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/protobuf";
+      rev = "d3c38a4eb4970272b87a425ae00ccc4548e2f9bb";
+      sha256 = "0sz6x3qaw1gcq9zf90f8arizg5hpczpangz9aq5syxj8iziyi114";
+    };
+  }
+]
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 318cdfedb171..8eba5b1338de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6198,6 +6198,8 @@ in
 
   tpm2-tools = callPackage ../tools/security/tpm2-tools { };
 
+  trezorencrypt = callPackage ../tools/misc/trezorencrypt { };
+
   trezord = callPackage ../servers/trezord { };
 
   tthsum = callPackage ../applications/misc/tthsum { };
