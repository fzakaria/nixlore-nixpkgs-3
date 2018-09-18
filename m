From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adafruit-ampy: Init at 1.0.5
Date: Tue, 18 Sep 2018 14:23:15 +0000
Message-ID: <46836.patch.69bbd25ccb35@nixpkgs.nixlore.dev>
In-Reply-To: <46836@nixpkgs.nixlore.dev>
References: <46836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46836/commits/69bbd25ccb35d9ffb1f1af42ce2f70e405208d40
X-GitHub-Login: ivanovsaleksejs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/adafruit-ampy/default.nix           | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/adafruit-ampy/default.nix

diff --git a/pkgs/development/tools/adafruit-ampy/default.nix b/pkgs/development/tools/adafruit-ampy/default.nix
new file mode 100644
index 000000000000..79ae23adb218
--- /dev/null
+++ b/pkgs/development/tools/adafruit-ampy/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, pythonPackages }:
+
+pythonPackages.buildPythonApplication rec {
+  name = "adafruit-ampy";
+
+  src = fetchFromGitHub {
+    owner = "adafruit";
+    repo = "ampy";
+    rev  = "1.0.5";
+    sha256 = "1h71w8dx49bmdawnwvnywmc95nqbd5pxcl6kdia55lxalas3pzw6";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    pyserial
+    click
+    python-dotenv
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Utility to interact with a MicroPython board over a serial connection";
+    homepage = https://github.com/adafruit/ampy;
+    license = stdenv.lib.licenses.mit;
+    maintainers = [];
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cce255e3728a..525c0fabc489 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7824,6 +7824,8 @@ with pkgs;
 
   alloy = callPackage ../development/tools/alloy { };
 
+  adafruit-ampy = callPackage ../development/tools/adafruit-ampy { };
+
   adtool = callPackage ../tools/admin/adtool { };
 
   augeas = callPackage ../tools/system/augeas { };
