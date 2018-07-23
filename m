From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] package naming
Date: Mon, 23 Jul 2018 00:36:59 +0000
Message-ID: <43991.patch.82c004063d4f@nixpkgs.nixlore.dev>
In-Reply-To: <43991@nixpkgs.nixlore.dev>
References: <43991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43991/commits/82c004063d4f0209d9c35e50c9e92b6b7c7f1bb7
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/solaar-master/default.nix            | 42 -------------------
 .../misc/solaar-unstable/default.nix          | 42 +++++++++++++++++++
 2 files changed, 42 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/misc/solaar-master/default.nix
 create mode 100644 pkgs/applications/misc/solaar-unstable/default.nix

diff --git a/pkgs/applications/misc/solaar-master/default.nix b/pkgs/applications/misc/solaar-master/default.nix
deleted file mode 100644
index 8e6d54fbab64..000000000000
--- a/pkgs/applications/misc/solaar-master/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{fetchFromGitHub, stdenv, gtk3, python34Packages, gobjectIntrospection}:
-python34Packages.buildPythonApplication rec {
-  name = "solaar-${version}";
-  version = "master";
-  namePrefix = "";
-  src = fetchFromGitHub {
-    owner = "pwr";
-    repo = "Solaar";
-    rev = "master";
-    sha256 = "0zy5vmjzdybnjf0mpp8rny11sc43gmm8172svsm9s51h7x0v83y3";
-  };
-
-  propagatedBuildInputs = [python34Packages.pygobject3 python34Packages.pyudev gobjectIntrospection gtk3];
-  postInstall = ''
-    wrapProgram "$out/bin/solaar" \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
-    wrapProgram "$out/bin/solaar-cli" \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
-  '';
-
-  enableParallelBuilding = true;
-  meta = with stdenv.lib; {
-    description = "Linux devices manager for the Logitech Unifying Receiver";
-    longDescription = ''
-      Solaar is a Linux device manager for Logitech’s Unifying Receiver
-      peripherals. It is able to pair/unpair devices to the receiver, and for
-      most devices read battery status.
-
-      It comes in two flavors, command-line and GUI. Both are able to list the
-      devices paired to a Unifying Receiver, show detailed info for each
-      device, and also pair/unpair supported devices with the receiver.
-
-      To be able to use it, make sure you have access to /dev/hidraw* files.
-    '';
-    license = licenses.gpl2;
-    homepage = https://pwr.github.io/Solaar/;
-    platforms = platforms.linux;
-    maintainers = [maintainers.spinus maintainers.ysndr];
-  };
-}
diff --git a/pkgs/applications/misc/solaar-unstable/default.nix b/pkgs/applications/misc/solaar-unstable/default.nix
new file mode 100644
index 000000000000..1251d195923f
--- /dev/null
+++ b/pkgs/applications/misc/solaar-unstable/default.nix
@@ -0,0 +1,42 @@
+{fetchFromGitHub, stdenv, gtk3, python34Packages, gobjectIntrospection}:
+python34Packages.buildPythonApplication rec {
+  name = "solaar-unstable-${version}";
+  version = "2018-02-02";
+  namePrefix = "";
+  src = fetchFromGitHub {
+    owner = "pwr";
+    repo = "Solaar";
+    rev = "master";
+    sha256 = "0zy5vmjzdybnjf0mpp8rny11sc43gmm8172svsm9s51h7x0v83y3";
+  };
+
+  propagatedBuildInputs = [python34Packages.pygobject3 python34Packages.pyudev gobjectIntrospection gtk3];
+  postInstall = ''
+    wrapProgram "$out/bin/solaar" \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
+    wrapProgram "$out/bin/solaar-cli" \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
+  '';
+
+  enableParallelBuilding = true;
+  meta = with stdenv.lib; {
+    description = "Linux devices manager for the Logitech Unifying Receiver";
+    longDescription = ''
+      Solaar is a Linux device manager for Logitech’s Unifying Receiver
+      peripherals. It is able to pair/unpair devices to the receiver, and for
+      most devices read battery status.
+
+      It comes in two flavors, command-line and GUI. Both are able to list the
+      devices paired to a Unifying Receiver, show detailed info for each
+      device, and also pair/unpair supported devices with the receiver.
+
+      To be able to use it, make sure you have access to /dev/hidraw* files.
+    '';
+    license = licenses.gpl2;
+    homepage = https://pwr.github.io/Solaar/;
+    platforms = platforms.linux;
+    maintainers = [maintainers.spinus maintainers.ysndr];
+  };
+}
