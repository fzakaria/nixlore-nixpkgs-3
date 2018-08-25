From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibtool: impure-symlink-style Darwin package
Date: Sat, 25 Aug 2018 19:30:27 +0000
Message-ID: <45634.patch.ae84760708bf@nixpkgs.nixlore.dev>
In-Reply-To: <45634@nixpkgs.nixlore.dev>
References: <45634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45634/commits/ae84760708bfdfafb9e21737e941d8c7d2bd402a
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/ibtool/default.nix | 29 ++++++++++++++++++++++
 pkgs/top-level/darwin-packages.nix         |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/ibtool/default.nix

diff --git a/pkgs/os-specific/darwin/ibtool/default.nix b/pkgs/os-specific/darwin/ibtool/default.nix
new file mode 100644
index 000000000000..23c73269da22
--- /dev/null
+++ b/pkgs/os-specific/darwin/ibtool/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+}:
+
+stdenv.mkDerivation rec
+{
+    name = "ibtool";
+
+    # Copying local files.
+    preferLocalBuild = true;
+
+    __propagatedImpureHostDeps = [ "/usr/lib/libxcselect.dylib"
+                                   "/usr/lib/libSystem.B.dylib"
+                                 ];
+
+    phases = [ "installPhase"
+               "fixupPhase"
+             ];
+
+    installPhase = ''
+        mkdir -p $out/bin
+        ln -s -L /usr/bin/ibtool $out/bin/ibtool
+    '';
+
+    meta = with stdenv.lib;
+    {
+        description = "ibtool xib compiler";
+        platforms = platforms.darwin;
+    };
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 047eab83bb42..86f2f4ae4191 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -80,4 +80,6 @@ in
 
   darling = callPackage ../os-specific/darwin/darling/default.nix { };
 
+  ibtool = callPackage ../os-specific/darwin/ibtool/default.nix { };
+
 })
