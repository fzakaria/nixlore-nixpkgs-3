From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.decorating: init at 0.6.1
Date: Sat, 10 Mar 2018 16:59:37 +0000
Message-ID: <36762.patch.84d36b6257a0@nixpkgs.nixlore.dev>
In-Reply-To: <36762@nixpkgs.nixlore.dev>
References: <36762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36762/commits/84d36b6257a0460243d7422618ac41f14b932416
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/decorating/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/decorating/default.nix

diff --git a/pkgs/development/python-modules/decorating/default.nix b/pkgs/development/python-modules/decorating/default.nix
new file mode 100644
index 000000000000..5f86d2846996
--- /dev/null
+++ b/pkgs/development/python-modules/decorating/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchPypi,
+  buildPythonPackage, isPy27, isPy34, isPy35, isPy36
+}:
+
+buildPythonPackage rec {
+  pname = "decorating";
+  version = "0.6.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "10s8fg9pm4aq88giq98c0rqa6r7pv622x3ywncq1anih1brxyvkn";
+  };
+
+  propagatedBuildInputs = [];
+
+  disabled = !(isPy27 || isPy34 || isPy35 || isPy36);
+
+  meta = with stdenv.lib; {
+    description = "A useful collection of decorators";
+    homepage    = "https://github.com/ryukinix/mal";
+    maintainers = [ maintainers.taktoa ];
+    license     = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f829f25ee0a6..3311506f3d05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3718,6 +3718,8 @@ in {
     };
   });
 
+  decorating = callPackage ../development/python-modules/decorating { };
+
   decorator = callPackage ../development/python-modules/decorator { };
 
   deform = buildPythonPackage rec {
