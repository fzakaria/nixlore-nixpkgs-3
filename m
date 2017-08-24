From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.backports_weakref: init 1.0rc1
Date: Thu, 24 Aug 2017 09:04:53 +0000
Message-ID: <28530.patch.96e1db5e7b54@nixpkgs.nixlore.dev>
In-Reply-To: <28530@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530/commits/96e1db5e7b5483bbc1baf811b41c098bf935918b
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backports_weakref/default.nix             | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/backports_weakref/default.nix

diff --git a/pkgs/development/python-modules/backports_weakref/default.nix b/pkgs/development/python-modules/backports_weakref/default.nix
new file mode 100644
index 000000000000..82bc9c967d41
--- /dev/null
+++ b/pkgs/development/python-modules/backports_weakref/default.nix
@@ -0,0 +1,20 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "backports.weakref";
+  version = "1.0rc1";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "14i8m3lspykdfpzf50grij3z286j9q8f32f2bnwdicv659qvy4w8";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Backports of new features in Python’s weakref module";
+    license = licenses.psfl;
+    maintainers = with maintainers; [ jpbernardy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d31406628df..76f0aedf4370 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -28657,9 +28657,12 @@ EOF
 
   preshed = callPackage ../development/python-modules/preshed { };
 
+  backports_weakref = callPackage ../development/python-modules/backports_weakref { }; 
+
   thinc = callPackage ../development/python-modules/thinc { };
 
   spacy = callPackage ../development/python-modules/spacy { };
+
 });
 
 in fix' (extends overrides packages)
