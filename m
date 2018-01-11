From: "Alexander Lebedev" <lebastr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tifffile: init at v0.13.0
Date: Thu, 11 Jan 2018 15:50:57 +0000
Message-ID: <33750.patch.286b785711c8@nixpkgs.nixlore.dev>
In-Reply-To: <33750@nixpkgs.nixlore.dev>
References: <33750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33750/commits/286b785711c85d935cb9ed3539c9538fb4bbb5e7
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tifffile/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/tifffile/default.nix

diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
new file mode 100644
index 000000000000..067fa35c9dcc
--- /dev/null
+++ b/pkgs/development/python-modules/tifffile/default.nix
@@ -0,0 +1,25 @@
+{lib, stdenv, fetchFromGitHub, python, buildPythonPackage, isPyPy, isPy27, numpy, nose,
+ enum34, pythonOlder, futures}:
+
+buildPythonPackage rec {
+  pname = "tifffile";
+  rev = "v0.13.0";
+  name = "${pname}-${rev}";
+
+  src = fetchFromGitHub {
+    owner = "blink1073";
+    repo = "tifffile";
+    inherit rev;
+    sha256 = "0adm1zf3b4gf8yjriidjnl9abcycqiy5bzannwyb8rcbh3jwdbzv";
+  };
+
+  buildInputs = [ nose ];
+    
+  propagatedBuildInputs = [ numpy ] ++ lib.optional isPy27 futures ++ lib.optional (pythonOlder "3.0") enum34;
+
+  meta = {
+    description = "Read and write image data from and to TIFF files.";
+    homepage = https://github.com/blink1073/tifffile;
+    maintainers = with lib.maintainers; [ lebastr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 855b340071a4..1ccb09e77f0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17802,6 +17802,8 @@ in {
 
   tiros = callPackage ../development/python-modules/tiros { };
 
+  tifffile = callPackage ../development/python-modules/tifffile { };
+    
   # Tkinter/tkinter is part of the Python standard library.
   # The Python interpreters in Nixpkgs come without tkinter by default.
   # To make the module available, we make it available as any other
