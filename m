From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Buildbot: 0.8.12 -> 0.8.14
Date: Mon, 15 Aug 2016 16:57:02 +0000
Message-ID: <17761.patch.6fb98e27b9d6@nixpkgs.nixlore.dev>
In-Reply-To: <17761@nixpkgs.nixlore.dev>
References: <17761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17761/commits/6fb98e27b9d617ac3cb9d316bf2e5e097ceb9c61
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current Buildbot8 package is broken.  This commit fixes it.

- Built on Linux
- Tested execution of all binary files
---
 lib/maintainers.nix                           |  1 +
 .../tools/build-managers/buildbot/default.nix | 82 -------------------
 .../build-managers/buildbot8/default.nix      | 49 +++++++++++
 pkgs/top-level/all-packages.nix               |  7 +-
 pkgs/top-level/python-packages.nix            | 43 ++++++++++
 5 files changed, 98 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/buildbot/default.nix
 create mode 100644 pkgs/development/tools/build-managers/buildbot8/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 7f6c823d68b9..b329b2a5401b 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -269,6 +269,7 @@
   mudri = "James Wood <lamudri@gmail.com>";
   muflax = "Stefan Dorn <mail@muflax.com>";
   myrl = "Myrl Hex <myrl.0xf@gmail.com>";
+  nand0p = "Fernando Jose Pando <nando@hex7.com>";
   nathan-gs = "Nathan Bijnens <nathan@nathan.gs>";
   Nate-Devv = "Nathan Moore <natedevv@gmail.com>";
   nckx = "Tobias Geerinckx-Rice <tobias.geerinckx.rice@gmail.com>";
diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
deleted file mode 100644
index 94d9008a4f33..000000000000
--- a/pkgs/development/tools/build-managers/buildbot/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ stdenv, buildPythonApplication, fetchurl, twisted, dateutil, jinja2
-, sqlalchemy_migrate_0_7
-, enableDebugClient ? false, pygobject ? null, pyGtkGlade ? null
-}:
-
-# enableDebugClient enables "buildbot debugclient", a Gtk-based debug control
-# panel. Its mostly for developers.
-
-assert enableDebugClient -> pygobject != null && pyGtkGlade != null;
-
-buildPythonApplication (rec {
-  name = "buildbot-0.8.12";
-  namePrefix = "";
-
-  src = fetchurl {
-    url = "mirror://pypi/b/buildbot/${name}.tar.gz";
-    sha256 = "1mn4h04sp6smr3ahqfflys15cpn13q9mfkapcs2jc4ppvxv6kdn6";
-  };
-
-  patchPhase =
-    # The code insists on /usr/bin/tail, /usr/bin/make, etc.
-    '' echo "patching erroneous absolute path references..."
-       for i in $(find -name \*.py)
-       do
-         sed -i "$i" \
-             -e "s|/usr/bin/python|$(type -P python)|g ; s|/usr/bin/||g"
-       done
-
-      sed -i 's/==/>=/' setup.py
-    '';
-
-  propagatedBuildInputs =
-    [ twisted dateutil jinja2 sqlalchemy_migrate_0_7
-    ] ++ stdenv.lib.optional enableDebugClient [ pygobject pyGtkGlade ];
-
-  # What's up with this?! 'trial' should be 'test', no?
-  #
-  # running tests
-  # usage: setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
-  #    or: setup.py --help [cmd1 cmd2 ...]
-  #    or: setup.py --help-commands
-  #    or: setup.py cmd --help
-  #
-  # error: invalid command 'trial'
-  doCheck = false;
-
-  postInstall = ''
-    mkdir -p "$out/share/man/man1"
-    cp docs/buildbot.1 "$out/share/man/man1"
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = http://buildbot.net/;
-    license = stdenv.lib.licenses.gpl2Plus;
-    # Of course, we don't really need that on NixOS.  :-)
-    description = "Continuous integration system that automates the build/test cycle";
-    longDescription =
-      '' The BuildBot is a system to automate the compile/test cycle
-         required by most software projects to validate code changes.  By
-         automatically rebuilding and testing the tree each time something
-         has changed, build problems are pinpointed quickly, before other
-         developers are inconvenienced by the failure.  The guilty
-         developer can be identified and harassed without human
-         intervention.  By running the builds on a variety of platforms,
-         developers who do not have the facilities to test their changes
-         everywhere before checkin will at least know shortly afterwards
-         whether they have broken the build or not.  Warning counts, lint
-         checks, image size, compile time, and other build parameters can
-         be tracked over time, are more visible, and are therefore easier
-         to improve.
-
-         The overall goal is to reduce tree breakage and provide a platform
-         to run tests or code-quality checks that are too annoying or
-         pedantic for any human to waste their time with.  Developers get
-         immediate (and potentially public) feedback about their changes,
-         encouraging them to be more careful about testing before checking
-         in code.
-      '';
-    maintainers = with maintainers; [ bjornfor ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/development/tools/build-managers/buildbot8/default.nix b/pkgs/development/tools/build-managers/buildbot8/default.nix
new file mode 100644
index 000000000000..2bb32e8237e7
--- /dev/null
+++ b/pkgs/development/tools/build-managers/buildbot8/default.nix
@@ -0,0 +1,49 @@
+{ stdenv,
+  buildPythonApplication,
+  fetchurl,
+  twisted,
+  dateutil,
+  jinja2,
+  sqlalchemy,
+  sqlalchemy_migrate,
+  pysqlite2,
+}:
+
+buildPythonApplication (rec {
+  name = "buildbot-0.8.14";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/39/19/c8f8845d302b7df9d44a86a00911ccd12c0f8835bd6c562ae57b826fda29/buildbot-0.8.14.tar.gz";
+    sha256 = "0r79fs305qdr2rjfg3kpip4350ypx00qh9gvm0ic48kmpl3zs7ik";
+  };
+
+  propagatedBuildInputs =
+    [ twisted
+      dateutil
+      jinja2
+      sqlalchemy
+      sqlalchemy_migrate
+      pysqlite2
+    ];
+
+  doCheck = false;
+  # error: invalid command 'trial' 
+
+  postInstall = ''
+    mkdir -p "$out/share/man/man1"
+    cp docs/buildbot.1 "$out/share/man/man1"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://buildbot.net/;
+    license = stdenv.lib.licenses.gpl2Plus;
+    description = "Continuous integration system that automates the build/test cycle";
+    longDescription =
+      '' The BuildBot is a system to automate the compile/test cycle
+         required by most software projects to validate code changes.
+      '';
+    maintainers = with maintainers; [ bjornfor nand0p ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3e603eb3d29..0d2e7fab05b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6192,9 +6192,12 @@ in
     wxGTK = wxGTK30;
   };
 
-  buildbot = callPackage ../development/tools/build-managers/buildbot {
-    inherit (pythonPackages) twisted jinja2 sqlalchemy_migrate_0_7;
+  buildbot8 = callPackage ../development/tools/build-managers/buildbot8 {
+    inherit (pythonPackages) twisted jinja2;
     dateutil = pythonPackages.dateutil_1_5;
+    sqlalchemy = pythonPackages.sqlalchemy_bb8;
+    sqlalchemy_migrate = pythonPackages.sqlalchemy_migrate_bb8;
+    pysqlite2 = pythonPackages.pysqlite;
   };
 
   buildbot-slave = callPackage ../development/tools/build-managers/buildbot-slave {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be4a69ef7b01..67504e9a7e3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29288,4 +29288,47 @@ in modules // {
       sha256 = "14kb9gxw39zhvrijhp066b4bm6bgv35iw56c394y4dyczpha0dij";
     };
   };
+
+  sqlalchemy_bb8 = buildPythonPackage rec {
+    name = "sqlalchemy-${version}";
+    version = "0.7.8";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/S/SQLAlchemy/${name}.tar.gz";
+      sha256 = "0rhxgr85xdhjn467qfs0dkyj8x46zxcv6ad3dfx3w14xbkb3kakp";
+    };
+
+    doCheck = false;
+    # ERROR: test.engine.test_execute.EchoTest.test_echo_flag_independence
+
+    propagatedBuildInputs = with self; [ pysqlite ];
+
+    meta = {
+      description = "SQL Alchemy for buildbot8.";
+      license     = licenses.asl20;
+      maintainers = with maintainers; [ nand0p ];
+    };
+  };
+
+  sqlalchemy_migrate_bb8 = buildPythonPackage rec {
+    name = "sqlalchemy-migrate-${version}";
+    version = "0.7.2";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/0b/af/d3d59014c3629ac8087082a7772fc29af67c30eebf43c62b3cf240d71504/sqlalchemy-migrate-0.7.2.tar.gz";
+      sha256 = "0cw3q83q3bmq0izrq10y46svsfvwqnj6bcqivgz47w96xrlcfmbz";
+    };
+
+    doCheck = false;
+    # ERROR: Failure: IOError (You must specify the databases to use for testing!
+
+    propagatedBuildInputs = with self; [ tempita decorator nose unittest2 scripttest sqlalchemy_bb8 ];
+
+    meta = {
+      description = "sqlalchemy-migrate for buildbot8.";
+      license     = licenses.asl20;
+      maintainers = with maintainers; [ nand0p ];
+    };
+  };
+
 }
