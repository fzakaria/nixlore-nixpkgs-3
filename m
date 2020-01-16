From: "Antoine Roy-Gobeil" <antoine@plot.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.dash-renderer: init at 1.2.3
Date: Thu, 16 Jan 2020 17:50:33 +0000
Message-ID: <77837.patch.8b18240e8909@nixpkgs.nixlore.dev>
In-Reply-To: <77837@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837/commits/8b18240e89094c98a3bd62359b9b91fc324e6c5f
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash-renderer/default.nix  | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/dash-renderer/default.nix

diff --git a/pkgs/development/python-modules/dash-renderer/default.nix b/pkgs/development/python-modules/dash-renderer/default.nix
new file mode 100644
index 000000000000..70a78453fa51
--- /dev/null
+++ b/pkgs/development/python-modules/dash-renderer/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "dash_renderer";
+  version = "1.2.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ccsykv24dz9xj24106aaj7f0w7x7sv7mamjbx0m6k0wyhh58vw1";
+  };
+
+  # No tests in archive
+  doCheck = false;
+
+  meta = {
+    description = "Renderer for the Dash framework";
+    homepage = https://dash.plot.ly/;
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6600b33d699..f35447e0a8cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2438,6 +2438,8 @@ in {
 
   dash-html-components = callPackage ../development/python-modules/dash-html-components { };
 
+  dash-renderer = callPackage ../development/python-modules/dash-renderer { };
+
   dateparser = callPackage ../development/python-modules/dateparser { };
 
   # Actual name of package
