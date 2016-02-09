From: "tg(x)" <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kedpm
Date: Tue, 09 Feb 2016 23:00:34 +0000
Message-ID: <12906.patch.944d2a391b7e@nixpkgs.nixlore.dev>
In-Reply-To: <12906@nixpkgs.nixlore.dev>
References: <12906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12906/commits/944d2a391b7e146929776e948e3ca0bab38ae95c
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kedpm/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/misc/kedpm/default.nix

diff --git a/pkgs/applications/misc/kedpm/default.nix b/pkgs/applications/misc/kedpm/default.nix
new file mode 100644
index 000000000000..608d7a1e877a
--- /dev/null
+++ b/pkgs/applications/misc/kedpm/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, pythonPackages, pygtk, pycrypto, python27Packages }:
+
+with stdenv;
+pythonPackages.buildPythonPackage rec {
+  name = "kedpm-${version}";
+  version = "0.4.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/kedpm/${name}.tar.gz";
+    sha256 = "0a7wq96mfwm5m1bnkrabvs589fd21bs4361c2ggzs401k55b9pzi";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ pygtk pycrypto python27Packages.readline ];
+
+  meta = {
+    description = "KED Password Manager";
+    homepage    = "http://kedpm.sourceforge.net";
+    license     = lib.licenses.gpl2Plus;
+    platforms   = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40e92629064c..a39330188d12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11887,6 +11887,8 @@ let
 
   evopedia = callPackage ../applications/misc/evopedia { };
 
+  kedpm = callPackage ../applications/misc/kedpm { };
+
   keepassx = callPackage ../applications/misc/keepassx { };
   keepassx2 = callPackage ../applications/misc/keepassx/2.0.nix { };
 
