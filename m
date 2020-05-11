From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python.pkgs.speechpy: init at 2.4
Date: Mon, 11 May 2020 20:19:42 +0000
Message-ID: <87621.patch.e7ff27a27f5f@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621/commits/e7ff27a27f5fcb81362b5bb33dc1b85b200e0067
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for mycroft-precise.
---
 .../python-modules/speechpy/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/speechpy/default.nix

diff --git a/pkgs/development/python-modules/speechpy/default.nix b/pkgs/development/python-modules/speechpy/default.nix
new file mode 100644
index 000000000000..68a5ae7a1b38
--- /dev/null
+++ b/pkgs/development/python-modules/speechpy/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, numpy
+, scipy
+}:
+
+buildPythonPackage rec {
+  # FIXME what is the difference to `speechpy`?
+  pname = "speechpy-fast";
+  version = "2.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    # sha256 = "0qpwb3d6kfhbwhfvl9f0yjcqdjhaqd9alskrwmlai8paz5715xbi";
+    sha256 = "0xwm8xycsqr8kjqyg3b6ddv2nmvkpr0ai22lvd6k787wh5jsby1n";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+  ];
+
+  meta = with lib; {
+    description = "A Library for Speech Processing and Recognition";
+    homepage = "https://github.com/astorfi/speechpy";
+    maintainers = with maintainers; [ timokau ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b1dbe7c220b..83bd51caa103 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6605,6 +6605,8 @@ in {
 
   speaklater = callPackage ../development/python-modules/speaklater { };
 
+  speechpy = callPackage ../development/python-modules/speechpy { };
+
   speedtest-cli = callPackage ../development/python-modules/speedtest-cli { };
 
   pushbullet = callPackage ../development/python-modules/pushbullet { };
