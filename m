From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: patch vscode wrapper to use predetermined path
Date: Tue, 05 Mar 2019 14:25:49 +0000
Message-ID: <56885.patch.55aea6cf517b@nixpkgs.nixlore.dev>
In-Reply-To: <56885@nixpkgs.nixlore.dev>
References: <56885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56885/commits/55aea6cf517b8001e5ffba7d4e9e1b1ab3d33c0f
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/Absolute_VSCODE_PATH.patch | 24 +++++++++++++++++++
 pkgs/applications/editors/vscode/default.nix  |  5 ++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/Absolute_VSCODE_PATH.patch

diff --git a/pkgs/applications/editors/vscode/Absolute_VSCODE_PATH.patch b/pkgs/applications/editors/vscode/Absolute_VSCODE_PATH.patch
new file mode 100644
index 000000000000..6e0e5c927616
--- /dev/null
+++ b/pkgs/applications/editors/vscode/Absolute_VSCODE_PATH.patch
@@ -0,0 +1,24 @@
+diff --git a/resources/linux/bin/code.sh b/resources/linux/bin/code.sh
+index 55f50b6f1c..3552f0c4fa 100755
+--- a/bin/code
++++ b/bin/code
+@@ -17,18 +17,7 @@ if [ "$(id -u)" = "0" ]; then
+ 	fi
+ fi
+ 
+-if [ ! -L $0 ]; then
+-	# if path is not a symlink, find relatively
+-	VSCODE_PATH="$(dirname $0)/.."
+-else
+-	if which readlink >/dev/null; then
+-		# if readlink exists, follow the symlink and find relatively
+-		VSCODE_PATH="$(dirname $(readlink -f $0))/.."
+-	else
+-		# else use the standard install location
+-		VSCODE_PATH="/usr/share/code"
+-	fi
+-fi
++VSCODE_PATH="@out@/lib/vscode/"
+ 
+ ELECTRON="$VSCODE_PATH/@@NAME@@"
+ CLI="$VSCODE_PATH/resources/app/out/cli.js"
diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index 78d7d96d3961..317c4a7e0472 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -87,6 +87,11 @@ in
     dontBuild = true;
     dontConfigure = true;
 
+    patchPhase = ''
+      substituteAll ${./Absolute_VSCODE_PATH.patch} ../Absolute_VSCODE_PATH.patch
+      patch -p1 ../Absolute_VSCODE_PATH.patch
+    '';
+
     installPhase =
       if system == "x86_64-darwin" then ''
         mkdir -p $out/lib/vscode $out/bin
