From: "Christian Richter" <mail@christian-richter.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mop: init at 0.2.0
Date: Tue, 05 Jul 2016 12:45:13 +0000
Message-ID: <16728.patch.3df86ee78352@nixpkgs.nixlore.dev>
In-Reply-To: <16728@nixpkgs.nixlore.dev>
References: <16728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16728/commits/3df86ee78352e794e993b82b55691a31e6333575
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mop/default.nix | 30 ++++++++++++++++++++++++++
 pkgs/applications/misc/mop/deps.json   |  8 +++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/misc/mop/default.nix
 create mode 100644 pkgs/applications/misc/mop/deps.json

diff --git a/pkgs/applications/misc/mop/default.nix b/pkgs/applications/misc/mop/default.nix
new file mode 100644
index 000000000000..58508e6b3a5f
--- /dev/null
+++ b/pkgs/applications/misc/mop/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, buildGoPackage, fetchgit }:
+
+buildGoPackage rec {
+  name = "mop-${version}";
+  version = "0.2.0";
+  rev = "bc666ec165d08b43134f7ec0bf29083ad5466243";
+
+  goPackagePath = "github.com/michaeldv/mop";
+  goDeps = ./deps.json;
+
+  preConfigure = ''
+    for i in $(find . -type f);do
+        sed -i $i -e s/"michaeldv\/termbox-go"/"nsf\/termbox-go"/g
+    done
+    sed -i Makefile -e s/"mop\/cmd"/"mop\/mop"/g
+    mv cmd mop
+  '';
+
+  src = fetchgit {
+    inherit rev;
+    url = "https://github.com/michaeldv/mop";
+    sha256 = "0zp51g9i8rw6acs4vnrxclbxa5z1v0a0m1xx27szszp0rphcczkx";
+  };
+
+  meta = {
+    description = "Simple stock tracker implemented in go";
+    homepage =  https://github.com/mop-tracker/mop;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/applications/misc/mop/deps.json b/pkgs/applications/misc/mop/deps.json
new file mode 100644
index 000000000000..e1b40df83104
--- /dev/null
+++ b/pkgs/applications/misc/mop/deps.json
@@ -0,0 +1,8 @@
+[
+  {
+    "include": "../../libs.json",
+    "packages": [
+      "github.com/nsf/termbox-go"
+    ]
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b056fa699902..935295653f46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17303,4 +17303,6 @@ in
   maphosts = callPackage ../tools/networking/maphosts {};
 
   zuki-themes = callPackage ../misc/themes/zuki { };
+
+  mop = callPackage ../applications/misc/mop { };
 }
