From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minigalaxy: init at 0.9.4
Date: Tue, 21 Apr 2020 07:08:03 +0000
Message-ID: <85658.patch.123328ad09fa@nixpkgs.nixlore.dev>
In-Reply-To: <85658@nixpkgs.nixlore.dev>
References: <85658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85658/commits/123328ad09faef883c97ee565c6bfc11c3baf680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/minigalaxy/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/misc/minigalaxy/default.nix

diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
new file mode 100644
index 000000000000..f318b2f4fc35
--- /dev/null
+++ b/pkgs/applications/misc/minigalaxy/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonApplication, lib, fetchFromGitHub, glib-networking
+, gobjectIntrospection, gtk3, setuptools, gettext, wrapGAppsHook, docutils
+, pygobject3, requests, steam-run, webkitgtk }:
+
+buildPythonApplication rec {
+  pname = "minigalaxy";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "sharkwouter";
+    repo = pname;
+    rev = version;
+    sha256 = "0m8r5gb1k9cjji64rswximl49klychxzbzxhmfrpjq57c0zg5vs8";
+  };
+
+  doCheck = false;
+
+  buildInputs = [ glib-networking gobjectIntrospection gtk3 setuptools ];
+  nativeBuildInputs = [ gettext wrapGAppsHook ];
+  propagatedBuildInputs = [ docutils pygobject3 requests steam-run webkitgtk ];
+
+  # Prevent homeless error
+  preCheck = "export HOME=$PWD";
+
+  # Run Linux games using the Steam Runtime by using steam-run in the wrapper
+  postFixup = ''
+    sed -e 's/exec -a "$0"/exec -a "$0" steam-run/' -i $out/bin/minigalaxy
+  '';
+
+  meta = with lib; {
+    homepage = "https://sharkwouter.github.io/minigalaxy/";
+    downloadPage = "https://github.com/sharkwouter/minigalaxy/releases";
+    description = "A simple GOG client for Linux";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ joshuafern ];
+    platforms = platforms.linux;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0e9fb15131..7f07729c8584 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20590,6 +20590,8 @@ in
 
   minicom = callPackage ../tools/misc/minicom { };
 
+  minigalaxy = python3.pkgs.callPackage ../applications/misc/minigalaxy { };
+
   minimodem = callPackage ../applications/radio/minimodem { };
 
   minidjvu = callPackage ../applications/graphics/minidjvu { };
