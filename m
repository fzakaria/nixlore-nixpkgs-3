From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add nix expression for vdirsyncer
Date: Sat, 31 Jan 2015 11:32:38 +0000
Message-ID: <6076.patch.e5a0d8bc615b@nixpkgs.nixlore.dev>
In-Reply-To: <6076@nixpkgs.nixlore.dev>
References: <6076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6076/commits/e5a0d8bc615b0c9a602a05f22ddf2c9392056230
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vdirsyncer/default.nix | 32 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  4 ++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/vdirsyncer/default.nix

diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
new file mode 100644
index 000000000000..7a42ec48fb67
--- /dev/null
+++ b/pkgs/tools/misc/vdirsyncer/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchurl, pythonPackages }:
+
+pythonPackages.buildPythonPackage rec {
+  version = "0.4.2";
+  name = "vdirsyncer-${version}";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = https://github.com/untitaker/vdirsyncer/archive/0.4.2.tar.gz;
+    sha256 = "008181mglbrp5jsvpxr59b6w4mw26h4s4gwij152i47mfbrizsl4";
+  };
+
+  pythonPath = with pythonPackages; [
+    icalendar
+    click
+    requests
+    lxml
+    setuptools
+    requests_toolbelt
+    requests2
+    atomicwrites
+  ];
+
+  meta = {
+    homepage = https://github.com/untitaker/vdirsyncer;
+    description = "Synchronize calendars and contacts";
+    maintainers = [ lib.maintainers.matthiasbeyer ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f4914db59fe..4a2f86d354f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11383,6 +11383,10 @@ let
 
   vcprompt = callPackage ../applications/version-management/vcprompt { };
 
+ vdirsyncer = callPackage ../tools/misc/vdirsyncer {
+   pythonPackages = python3Packages;
+ };
+
   vdpauinfo = callPackage ../tools/X11/vdpauinfo { };
 
   veracity = callPackage ../applications/version-management/veracity {};
