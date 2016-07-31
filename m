From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gstreamer: make the top-level an installable package
Date: Sun, 31 Jul 2016 14:47:21 +0000
Message-ID: <17401.patch.08c123d33536@nixpkgs.nixlore.dev>
In-Reply-To: <17401@nixpkgs.nixlore.dev>
References: <17401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17401/commits/08c123d33536cd7ffced92bc0f690b36971e267d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/gstreamer/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix                 |  4 ++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/gstreamer/default.nix

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
new file mode 100644
index 000000000000..2d6854d4ce5c
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -0,0 +1,17 @@
+{ buildEnv, lib, gst_all, makeWrapper }:
+buildEnv {
+  name = gst_all.gstreamer.name;
+  paths = with lib; filter isDerivation (attrValues gst_all);
+
+  buildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    for prog in $out/bin/*; do
+      wrapProgram "$prog" --set GST_PLUGIN_SYSTEM_PATH $out/lib/gstreamer-1.0
+    done
+  '';
+
+  meta = gst_all.gstreamer.meta // {
+    description = "Bundle of GStreamer and all it's plugins";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1091e6a2a41f..3ff79fe7c430 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7415,6 +7415,10 @@ in
 
   qt-gstreamer1 = gst_all_1.qt-gstreamer;
 
+  gstreamer = callPackage ../development/libraries/gstreamer {
+    gst_all = gst_all_1;
+  };
+
   gusb = callPackage ../development/libraries/gusb {
     inherit (gnome) gtkdoc;
   };
