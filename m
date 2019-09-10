From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mulpyplexer: init at 0.08
Date: Tue, 10 Sep 2019 15:50:37 +0000
Message-ID: <68429.patch.d396d8e3e4c8@nixpkgs.nixlore.dev>
In-Reply-To: <68429@nixpkgs.nixlore.dev>
References: <68429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68429/commits/d396d8e3e4c8f11aa966f65f305c90e30e08e728
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mulpyplexer/default.nix    | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/mulpyplexer/default.nix

diff --git a/pkgs/development/python-modules/mulpyplexer/default.nix b/pkgs/development/python-modules/mulpyplexer/default.nix
new file mode 100644
index 000000000000..cd81b0117ed3
--- /dev/null
+++ b/pkgs/development/python-modules/mulpyplexer/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "mulpyplexer";
+  version = "0.08";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ca930b229e21fe0ed259788e2d871eb13e54d17e29d7f25347573ae87768c5fe";
+  };
+
+  meta = with lib; {
+    description = "Multiplex interactions with lists of python objects";
+    homepage = "https://github.com/zardus/mulpyplexer";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e71d1de3ec8..280e29ece95b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -740,6 +740,8 @@ in {
   msrestazure = callPackage ../development/python-modules/msrestazure { };
   msrest = callPackage ../development/python-modules/msrest { };
 
+  mulpyplexer = callPackage ../development/python-modules/mulpyplexer { };
+
   multiset = callPackage ../development/python-modules/multiset { };
 
   mwclient = callPackage ../development/python-modules/mwclient { };
