From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.pantable: init at 0.12.2
Date: Fri, 15 Feb 2019 00:37:30 +0000
Message-ID: <55797.patch.3bf0e65c274f@nixpkgs.nixlore.dev>
In-Reply-To: <55797@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797/commits/3bf0e65c274fd41f746576b5de3c163a920234f0
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/pantable/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/text/pantable/default.nix

diff --git a/pkgs/tools/text/pantable/default.nix b/pkgs/tools/text/pantable/default.nix
new file mode 100644
index 000000000000..da370f45b9f2
--- /dev/null
+++ b/pkgs/tools/text/pantable/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, pythonAtLeast, isPy27, fetchPypi
+, panflute, backports_csv }:
+
+buildPythonPackage rec {
+  pname = "pantable";
+  version = "0.12.2";
+
+  disabled = ! pythonAtLeast "3.5" && !isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1wk3fff87jf3srx0q370ggblng0vxx0lphxhy8m2wypw7ap3q8xw";
+  };
+
+  propagatedBuildInputs = [ panflute backports_csv ];
+
+  meta = with lib; {
+    description = "CSV Tables in Markdown: Pandoc Filter for CSV Tables";
+    homepage = https://ickc.github.io/pantable/;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ leenaars ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c5c9ec8e917..7888ba6ebdbc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4691,6 +4691,8 @@ in
     '';
   });
 
+  pantable = python3Packages.callPackage ../tools/text/pantable { };
+
   pamtester = callPackage ../tools/security/pamtester { };
 
   paper-gtk-theme = callPackage ../misc/themes/paper { };
