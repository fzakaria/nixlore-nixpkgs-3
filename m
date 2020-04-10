From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.setuptools-rust: init at 0.10.6 (WIP)
Date: Fri, 10 Apr 2020 22:05:30 +0000
Message-ID: <84945.patch.39a4218af888@nixpkgs.nixlore.dev>
In-Reply-To: <84945@nixpkgs.nixlore.dev>
References: <84945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84945/commits/39a4218af8889eb9e00005b59dbf60b192fb95ab
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setuptools-rust/default.nix               | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/setuptools-rust/default.nix

diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
new file mode 100644
index 000000000000..1f05eba4838b
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pkgs
+  # Python Packages
+, semantic-version
+, toml
+  # Check inputs
+, pytest
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "setuptools-rust";
+  version = "0.10.6";
+
+  src = fetchFromGitHub {
+    owner = "PyO3";
+    repo = "setuptools-rust";
+    rev = "v${version}";
+    sha256 = "19q0b17n604ngcv8lq5imb91i37frr1gppi8rrg6s4f5aajsm5fm";
+  };
+
+  # buildInputs = [
+  #   pkgs.cargo
+  #   pkgs.rustc
+  # ];
+
+  propagatedBuildInputs = [
+    # pkgs.cargo
+    # pkgs.rustc  # permanent linking doesn't work as I hoped...
+    semantic-version
+    toml
+  ];
+
+  doCheck = true;
+  checkInputs = [ python pytest pkgs.rustc pkgs.cargo ];
+  dontUseSetuptoolsCheck = true;
+
+  # From .travis.yml:
+  checkPhase = ''
+    # pushd example_tomlgen
+    # DISTUTILS_DEBUG=1 python setup.py tomlgen_rust -w build
+    # popd
+
+    pushd html-py-ever
+    cp ../nix_run_setup .
+    DISTUTILS_DEBUG=1 python nix_run_setup install --prefix="$out"
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "Setuptools plugin for Rust support.";
+    homepage = "";
+    license = licenses.mit;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 329abe493209..0d63c95089c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3376,6 +3376,8 @@ in {
 
   setuptools-git = callPackage ../development/python-modules/setuptools-git { };
 
+  setuptools-rust = callPackage ../development/python-modules/setuptools-rust { };
+
   sievelib = callPackage ../development/python-modules/sievelib { };
 
   watchdog = callPackage ../development/python-modules/watchdog { };
