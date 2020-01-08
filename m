From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fido2luks: init at unstable-2020-1-2
Date: Wed, 08 Jan 2020 11:04:30 +0000
Message-ID: <77308.patch.c93e3be1d176@nixpkgs.nixlore.dev>
In-Reply-To: <77308@nixpkgs.nixlore.dev>
References: <77308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77308/commits/c93e3be1d176715d6e98c3a4b9af3a237e0e08a8
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fido2luks/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/security/fido2luks/default.nix

diff --git a/pkgs/tools/security/fido2luks/default.nix b/pkgs/tools/security/fido2luks/default.nix
new file mode 100644
index 000000000000..0c04d41f6694
--- /dev/null
+++ b/pkgs/tools/security/fido2luks/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, rustPlatform
+, cryptsetup
+, pkg-config
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "fido2luks";
+  version = "unstable-2020-1-2";
+
+  src = fetchFromGitHub {
+    owner = "shimunn";
+    repo = pname;
+    rev = "e7049a281a63e3f72f83b720eb44ccb0c65ed4e1";
+    sha256 = "007ay6y3hpha72b9dffr6if8164l5k26341ra83cq754jnh72s54";
+  };
+
+  cargoSha256 = "0393r7qglfqym1264ggr0kr9952wjc031gggs1rrqzl3rm3pmgsc";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ cryptsetup ];
+
+  meta = with stdenv.lib; {
+    description = "Decrypt your LUKS partition using a FIDO2 compatible authenticator";
+    homepage = "https://github.com/shimunn/fido2luks";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.mmahut ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef9531719eb1..054ec75d7033 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15121,6 +15121,8 @@ in
 
   felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
 
+  fido2luks = callPackage ../tools/security/fido2luks { };
+
   fingerd_bsd = callPackage ../servers/fingerd/bsd-fingerd { };
 
   firebird = callPackage ../servers/firebird { icu = null; stdenv = gcc5Stdenv; };
