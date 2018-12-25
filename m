From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pythonPackages.surt: init at 0.3.0
Date: Tue, 25 Dec 2018 07:05:17 +0000
Message-ID: <52814.patch.6688b6344e0b@nixpkgs.nixlore.dev>
In-Reply-To: <52814@nixpkgs.nixlore.dev>
References: <52814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52814/commits/6688b6344e0bd3d24848bbf0c833f56d3558e928
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/surt/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/surt/default.nix

diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
new file mode 100644
index 000000000000..0223b108578a
--- /dev/null
+++ b/pkgs/development/python-modules/surt/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, six
+, tldextract
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "surt";
+  version = "0.3.0";
+
+  # Fetch from GitHub because the PyPI tarball does not include tests/
+  src = fetchFromGitHub {
+    owner = "internetarchive";
+    repo = "surt";
+    rev = version;
+    sha256 = "10l8zz9ps31rqhawdbzrcnfq9rkzmaaqrkq6i5c35386h0i22c3g";
+  };
+
+  propagatedBuildInputs = [ six tldextract ];
+
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    py.test
+  '';
+
+  meta = with lib; {
+    description = "Sort-friendly URI Reordering Transform (SURT)";
+    homepage = https://github.com/internetarchive/surt;
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ ivan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26ce4a4377be..2d37e487022d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4481,6 +4481,8 @@ in {
 
   sure = callPackage ../development/python-modules/sure { };
 
+  surt = callPackage ../development/python-modules/surt { };
+
   svgwrite = callPackage ../development/python-modules/svgwrite { };
 
   freezegun = callPackage ../development/python-modules/freezegun { };
