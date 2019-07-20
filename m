From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.mastodonpy: init at 1.4.5
Date: Sat, 20 Jul 2019 19:40:43 +0000
Message-ID: <65187.patch.31d678077c10@nixpkgs.nixlore.dev>
In-Reply-To: <65187@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187/commits/31d678077c10285283fa69d3f8780350dc4c2a44
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../python-modules/mastodonpy/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/mastodonpy/default.nix

diff --git a/pkgs/development/python-modules/mastodonpy/default.nix b/pkgs/development/python-modules/mastodonpy/default.nix
new file mode 100644
index 000000000000..d3f25e5b1fa5
--- /dev/null
+++ b/pkgs/development/python-modules/mastodonpy/default.nix
@@ -0,0 +1,44 @@
+{ lib, buildPythonPackage, fetchPypi
+, decorator
+, six
+, requests
+, pytz
+, dateutil
+, python_magic
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "Mastodon.py";
+  version = "1.4.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1229wbckanp08bbqajsn31ggvay271d883nca28wpvsaqdsv8ci5";
+  };
+
+  propagatedBuildInputs = [
+    decorator
+    six
+    requests
+    pytz
+    dateutil
+    python_magic
+    setuptools
+  ];
+
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    py.test
+  '';
+
+  doCheck = false; # fails with "py.test: error: unrecognized arguments: --cov=mastodon"
+
+  meta = with lib; {
+    homepage = "https://github.com/halcy/Mastodon.py";
+    description = "Python wrapper for the Mastodon API";
+    license = licenses.mit;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b73a22719096..0679a0fd2acc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -923,6 +923,8 @@ in {
 
   mask-rcnn = callPackage ../development/python-modules/mask-rcnn { };
 
+  mastodonpy = callPackage ../development/python-modules/mastodonpy { };
+
   matchpy = callPackage ../development/python-modules/matchpy { };
 
   maxminddb = callPackage ../development/python-modules/maxminddb { };
