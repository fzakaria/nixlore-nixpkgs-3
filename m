From: "Vladislav Maraev" <vlad@maraev.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] torchtext: init at 0.4.0
Date: Mon, 07 Oct 2019 17:41:14 +0000
Message-ID: <70655.patch.f3a61c32cce9@nixpkgs.nixlore.dev>
In-Reply-To: <70655@nixpkgs.nixlore.dev>
References: <70655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70655/commits/f3a61c32cce927493a8e027addeb24e80eed7cc3
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchtext/default.nix      | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchtext/default.nix

diff --git a/pkgs/development/python-modules/torchtext/default.nix b/pkgs/development/python-modules/torchtext/default.nix
new file mode 100644
index 000000000000..e1dbf062ac69
--- /dev/null
+++ b/pkgs/development/python-modules/torchtext/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchPypi
+, tqdm    
+, requests
+, pytorch   
+, numpy   
+, six     
+, lib
+}:
+
+buildPythonPackage rec {
+  version = "0.4.0";
+  pname = "torchtext";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e04ca965fb1d74161fd1f4b5222ee4fa1ad6c02f1e7df213495883384f2fa408";
+  };
+
+  propagatedBuildInputs = [ tqdm requests pytorch numpy six ];
+
+  meta = {
+    homepage = https://pytorch.org;
+    description = "Data loaders and abstractions for text and NLP";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ vladmaraev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 670a7179bad9..470c96ff8abd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5767,6 +5767,8 @@ in {
 
   pypeg2 = callPackage ../development/python-modules/pypeg2 { };
 
+  torchtext = callPackage ../development/python-modules/torchtext { };
+
   torchvision = callPackage ../development/python-modules/torchvision { };
 
   jenkinsapi = callPackage ../development/python-modules/jenkinsapi { };
