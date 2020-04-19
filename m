From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcyaml: init at 1.0.1
Date: Sun, 19 Apr 2020 12:03:52 +0000
Message-ID: <85553.patch.3e7edbf62c2b@nixpkgs.nixlore.dev>
In-Reply-To: <85553@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553/commits/3e7edbf62c2b6afff6aa6c8b533bd0aaf9c55eda
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libcyaml/default.nix            | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/libcyaml/default.nix

diff --git a/pkgs/development/libraries/libcyaml/default.nix b/pkgs/development/libraries/libcyaml/default.nix
new file mode 100644
index 000000000000..1b24694edb73
--- /dev/null
+++ b/pkgs/development/libraries/libcyaml/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, libyaml }:
+
+stdenv.mkDerivation rec {
+  pname = "libcyaml";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "tlsa";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0h5ydyqdl8kzh526np3jsi0pm7ks16nh1hjkdsjcd6pacw7y6i6z";
+  };
+
+  buildInputs = [
+    libyaml
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = with stdenv.lib; {
+    description = "C library for reading and writing YAML";
+    homepage = "https://github.com/tlsa/libcyaml";
+    license = licenses.isc;
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b4e53658e6b..34cf4550c0a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4584,6 +4584,8 @@ in
 
   libcryptui = callPackage ../development/libraries/libcryptui { };
 
+  libcyaml = callPackage ../development/libraries/libcyaml  { };
+
   libsmi = callPackage ../development/libraries/libsmi { };
 
   libgen-cli = callPackage ../tools/misc/libgen-cli { };
