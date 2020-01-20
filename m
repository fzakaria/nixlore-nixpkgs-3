From: "Scott Dier" <scott@dier.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b2sdk: init at 1.0.2
Date: Mon, 20 Jan 2020 18:10:10 +0000
Message-ID: <78116.patch.40d0e9ae2e73@nixpkgs.nixlore.dev>
In-Reply-To: <78116@nixpkgs.nixlore.dev>
References: <78116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78116/commits/40d0e9ae2e73789f3e0f921e1f9d28dc06bc225a
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/b2sdk/default.nix          | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/b2sdk/default.nix

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
new file mode 100644
index 000000000000..82cd4c326159
--- /dev/null
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, mock, pyflakes, yapf, nose, arrow, logfury, requests, setuptools, six, tqdm}:
+
+buildPythonPackage rec {
+  pname = "b2sdk";
+  version = "1.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "143knykrlsdmk0748s4m7blp71r5n2bnk2gbsn72jlhn81zjyh0h";
+  };
+
+	postPatch = ''
+		sed 's/==\([0-9]\.\?\)\+//' -i requirements-test.txt
+	  substituteInPlace requirements-test.txt --replace "liccheck" ""
+  '';
+
+	checkInputs = [ mock pyflakes yapf nose ];
+	propagatedBuildInputs = [ arrow logfury requests setuptools six tqdm yapf ];
+
+  meta = with lib; {
+    homepage = https://github.com/Backblaze/b2-sdk-python;
+    description = "Python library to access B2 cloud storage.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sdier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f854138ba16..c9dcaf7b7d8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -466,6 +466,8 @@ in {
 
   azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
 
+	b2sdk = callPackage ../development/python-modules/b2sdk {};
+
   backports_csv = callPackage ../development/python-modules/backports_csv {};
 
   backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which {};
