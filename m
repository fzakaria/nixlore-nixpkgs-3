From: "Joshua Sarver" <joshua@netbeez.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mackup: init at 0.8.16
Date: Mon, 19 Feb 2018 02:57:52 +0000
Message-ID: <35163.patch.a86e3810ca24@nixpkgs.nixlore.dev>
In-Reply-To: <35163@nixpkgs.nixlore.dev>
References: <35163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35163/commits/a86e3810ca244c95e74397ec0fac5c5a3488c058
X-GitHub-Login: josh1703658784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/mackup/default.nix | 33 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/backup/mackup/default.nix

diff --git a/pkgs/tools/backup/mackup/default.nix b/pkgs/tools/backup/mackup/default.nix
new file mode 100644
index 000000000000..23781ed6177c
--- /dev/null
+++ b/pkgs/tools/backup/mackup/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, fetchurl
+, python2Packages
+, stdenv
+}:
+
+python2Packages.buildPythonApplication rec {
+    name = "mackup-0.8.16";
+
+    src = fetchurl {
+        url = "https://pypi.python.org/packages/e5/3a/e8a422e88dab6f734706a7612adc4715cc44512d48845295ceea7a9fc244/${name}.tar.gz";
+        sha256 = "0f5cb5srxa3bn7lbfs5rb4iqjs57blzvgypivndy756vsvm9ijrv";
+    };
+
+    "docopt" = python2Packages.buildPythonPackage {
+        name = "docopt-0.6.2";
+        doCheck = false;
+        src = fetchurl {
+            url = "https://pypi.python.org/packages/a2/55/8f8cab2afd404cf578136ef2cc5dfb50baa1761b68c9da1fb1e4eed343c9/docopt-0.6.2.tar.gz";
+            sha256 = "14f4hn6d1j4b99svwbaji8n2zj58qicyz19mm0x6pmhb50jsics9";
+        };
+    };
+
+    propagatedBuildInputs = [ docopt ];
+
+    meta = with stdenv.lib; {
+        homepage = https://github.com/lra/mackup;
+        description = "Keep your application settings in sync (OS X/Linux)";
+        license = licenses.gpl3;
+        maintainers = with maintainers; [ joshuaks ];
+    };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 911c13fbe29b..a41fa497add3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3431,6 +3431,8 @@ with pkgs;
 
   macchanger = callPackage ../os-specific/linux/macchanger { };
 
+  mackup = callPackage ../tools/backup/mackup { };
+
   madlang = haskell.lib.justStaticExecutables haskellPackages.madlang;
 
   mailcheck = callPackage ../applications/networking/mailreaders/mailcheck { };
