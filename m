From: =?utf-8?q?Katona_L=C3=A1szl=C3=B3?= <muoniurn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fehlstart: init at 9f4342d7
Date: Fri, 05 Aug 2016 09:41:03 +0000
Message-ID: <17530.patch.1578322080d3@nixpkgs.nixlore.dev>
In-Reply-To: <17530@nixpkgs.nixlore.dev>
References: <17530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17530/commits/1578322080d3f4466194259788f65c4b951fd456
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fehlstart/default.nix | 27 ++++++++++++++++++++
 pkgs/applications/misc/fehlstart/patch       | 20 +++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/misc/fehlstart/default.nix
 create mode 100644 pkgs/applications/misc/fehlstart/patch

diff --git a/pkgs/applications/misc/fehlstart/default.nix b/pkgs/applications/misc/fehlstart/default.nix
new file mode 100644
index 000000000000..f2c6c2cafebb
--- /dev/null
+++ b/pkgs/applications/misc/fehlstart/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, pkgconfig, gtk2, keybinder, fetchFromGitLab }:
+
+stdenv.mkDerivation {
+  name = "fehlstart-9f4342d7";
+
+  src = fetchFromGitLab {
+    owner = "fehlstart";
+    repo = "fehlstart";
+    rev = "9f4342d75ec5e2a46c13c99c34894bc275798441";
+    sha256 = "1rfzh7w6n2s9waprv7m1bhvqrk36a77ada7w655pqiwkhdj5q95i";
+  };
+
+  patches = [ ./patch ];
+  buildInputs = [ pkgconfig gtk2 keybinder ];
+
+  preConfigure = ''
+    export PREFIX=$out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Small desktop application launcher with reasonable memory footprint";
+    homepage = https://gitlab.com/fehlstart/fehlstart;
+    licence = licenses.gpl3;
+    maintainers = [ maintainers.mounium ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/misc/fehlstart/patch b/pkgs/applications/misc/fehlstart/patch
new file mode 100644
index 000000000000..b50e14f45489
--- /dev/null
+++ b/pkgs/applications/misc/fehlstart/patch
@@ -0,0 +1,20 @@
+--- fehlstart-9f4342d75ec5e2a46c13c99c34894bc275798441-src/fehlstart.c	1970-01-01 01:00:01.000000000 +0100
++++ fehlstart.c	2016-08-10 12:21:11.231638418 +0200
+@@ -779,9 +779,14 @@
+     read_settings(setting_file, &settings);
+     update_commands();
+     g_hash_table_foreach(action_map, update_launcher, NULL);
+-    add_launchers(STR_S(APPLICATIONS_DIR_0));
+-    add_launchers(STR_S(APPLICATIONS_DIR_1));
+-    add_launchers(STR_S(USER_APPLICATIONS_DIR));
++    char* nixprofiles = getenv("NIX_PROFILES");
++    char* pch = strtok(nixprofiles, " ");
++    while (pch != NULL)
++    {
++        String nix_dir = str_concat((String) { pch, strlen(pch), false },STR_S("/share/applications"));
++        add_launchers(nix_dir);
++        pch = strtok(NULL, " ");
++    }
+     return NULL;
+ }
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 747a53ddcc0b..f67de30c37a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12986,6 +12986,8 @@ in
 
   fbreader = callPackage ../applications/misc/fbreader { };
 
+  fehlstart = callPackage ../applications/misc/fehlstart { };
+
   fetchmail = callPackage ../applications/misc/fetchmail { };
 
   flacon = callPackage ../applications/audio/flacon { };
