From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] Buildbot9 and Plugins
Date: Fri, 12 Aug 2016 16:33:31 +0000
Message-ID: <17699.patch.f71c45142989@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699/commits/f71c45142989af63a1a1f39b4a2e0afff4553e4b
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildbot: init
  buildbot-0.9.0rc2

buildbot-worker: init
  buildbot-worker-0.9.0rc2

buildbot-ui: init
  buildbot-www-0.9.0rc2

buildbot-full: init
  buildbot-www-0.9.0rc1
  buildbot-waterfall-view-0.9.0rc2
  buildbot-console-view-0.9.0rc2

buildbot8: 0.8.12 -> 0.8.14
  moved to buildbot/8.nix

Tested on Linux
Tested execution of all binary files
---
 .../tools/build-managers/buildbot/8.nix       |  80 +++++++++++
 .../tools/build-managers/buildbot/default.nix | 127 +++++++++---------
 .../tools/build-managers/buildbot/plugins.nix |  91 +++++++++++++
 .../tools/build-managers/buildbot/worker.nix  |  24 ++++
 pkgs/top-level/all-packages.nix               |  12 +-
 5 files changed, 269 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/buildbot/8.nix
 create mode 100644 pkgs/development/tools/build-managers/buildbot/plugins.nix
 create mode 100644 pkgs/development/tools/build-managers/buildbot/worker.nix

diff --git a/pkgs/development/tools/build-managers/buildbot/8.nix b/pkgs/development/tools/build-managers/buildbot/8.nix
new file mode 100644
index 000000000000..e96a2ba88a72
--- /dev/null
+++ b/pkgs/development/tools/build-managers/buildbot/8.nix
@@ -0,0 +1,80 @@
+{ stdenv, buildPythonApplication, fetchurl, twisted, dateutil, jinja2
+, sqlalchemy_migrate_0_7
+, enableDebugClient ? false, pygobject ? null, pyGtkGlade ? null
+}:
+
+# enableDebugClient enables "buildbot debugclient", a Gtk-based debug control
+# panel. Its mostly for developers.
+
+assert enableDebugClient -> pygobject != null && pyGtkGlade != null;
+
+buildPythonApplication (rec {
+  name = "buildbot-0.8.12";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "mirror://pypi/b/buildbot/${name}.tar.gz";
+    sha256 = "1mn4h04sp6smr3ahqfflys15cpn13q9mfkapcs2jc4ppvxv6kdn6";
+  };
+
+  patchPhase =
+    # The code insists on /usr/bin/tail, /usr/bin/make, etc.
+    '' echo "patching erroneous absolute path references..."
+       for i in $(find -name \*.py)
+       do
+         sed -i "$i" \
+             -e "s|/usr/bin/python|$(type -P python)|g ; s|/usr/bin/||g"
+       done
+      sed -i 's/==/>=/' setup.py
+    '';
+
+  propagatedBuildInputs =
+    [ twisted dateutil jinja2 sqlalchemy_migrate_0_7
+    ] ++ stdenv.lib.optional enableDebugClient [ pygobject pyGtkGlade ];
+
+  # What's up with this?! 'trial' should be 'test', no?
+  #
+  # running tests
+  # usage: setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
+  #    or: setup.py --help [cmd1 cmd2 ...]
+  #    or: setup.py --help-commands
+  #    or: setup.py cmd --help
+  #
+  # error: invalid command 'trial'
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p "$out/share/man/man1"
+    cp docs/buildbot.1 "$out/share/man/man1"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://buildbot.net/;
+    license = stdenv.lib.licenses.gpl2Plus;
+    # Of course, we don't really need that on NixOS.  :-)
+    description = "Continuous integration system that automates the build/test cycle";
+    longDescription =
+      '' The BuildBot is a system to automate the compile/test cycle
+         required by most software projects to validate code changes.  By
+         automatically rebuilding and testing the tree each time something
+         has changed, build problems are pinpointed quickly, before other
+         developers are inconvenienced by the failure.  The guilty
+         developer can be identified and harassed without human
+         intervention.  By running the builds on a variety of platforms,
+         developers who do not have the facilities to test their changes
+         everywhere before checkin will at least know shortly afterwards
+         whether they have broken the build or not.  Warning counts, lint
+         checks, image size, compile time, and other build parameters can
+         be tracked over time, are more visible, and are therefore easier
+         to improve.
+         The overall goal is to reduce tree breakage and provide a platform
+         to run tests or code-quality checks that are too annoying or
+         pedantic for any human to waste their time with.  Developers get
+         immediate (and potentially public) feedback about their changes,
+         encouraging them to be more careful about testing before checking
+         in code.
+      '';
+    maintainers = with maintainers; [ bjornfor ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
index 94d9008a4f33..c93901a79489 100644
--- a/pkgs/development/tools/build-managers/buildbot/default.nix
+++ b/pkgs/development/tools/build-managers/buildbot/default.nix
@@ -1,82 +1,81 @@
-{ stdenv, buildPythonApplication, fetchurl, twisted, dateutil, jinja2
-, sqlalchemy_migrate_0_7
-, enableDebugClient ? false, pygobject ? null, pyGtkGlade ? null
+{ stdenv,
+  pythonPackages,
+  fetchurl,
+  plugins ? []
 }:
 
-# enableDebugClient enables "buildbot debugclient", a Gtk-based debug control
-# panel. Its mostly for developers.
+pythonPackages.buildPythonApplication (rec {
+  name = "${pname}-${version}";
+  pname = "buildbot";
+  version = "0.9.0rc2";
+  src = fetchurl {
+    url = "mirror://pypi/b/${pname}/${name}.tar.gz";
+    sha256 = "06xzbjzji3by4hldwr850fc989ymsfl2s8nil21klv2g00dgmcmk";
+  };
 
-assert enableDebugClient -> pygobject != null && pyGtkGlade != null;
+  buildInputs = with pythonPackages; [
+    lz4
+    txrequests
+    pyjade
+    boto3
+    moto
+    txgithub
+    mock
+    setuptoolsTrial
+    isort
+    pylint
+    astroid
+    pyflakes
+  ];
 
-buildPythonApplication (rec {
-  name = "buildbot-0.8.12";
-  namePrefix = "";
+  propagatedBuildInputs = with pythonPackages; [
 
-  src = fetchurl {
-    url = "mirror://pypi/b/buildbot/${name}.tar.gz";
-    sha256 = "1mn4h04sp6smr3ahqfflys15cpn13q9mfkapcs2jc4ppvxv6kdn6";
-  };
+    # core
+    twisted
+    jinja2
+    zope_interface
+    future
+    sqlalchemy
+    sqlalchemy_migrate
+    future
+    dateutil
+    txaio
+    autobahn
 
-  patchPhase =
-    # The code insists on /usr/bin/tail, /usr/bin/make, etc.
-    '' echo "patching erroneous absolute path references..."
-       for i in $(find -name \*.py)
-       do
-         sed -i "$i" \
-             -e "s|/usr/bin/python|$(type -P python)|g ; s|/usr/bin/||g"
-       done
+    # tls
+    pyopenssl
+    service-identity
+    idna
 
-      sed -i 's/==/>=/' setup.py
-    '';
+    # docs
+    sphinx
+    sphinxcontrib-blockdiag
+    sphinxcontrib-spelling
+    pyenchant
+    docutils
+    ramlfications
+    sphinx-jinja
 
-  propagatedBuildInputs =
-    [ twisted dateutil jinja2 sqlalchemy_migrate_0_7
-    ] ++ stdenv.lib.optional enableDebugClient [ pygobject pyGtkGlade ];
+  ] ++ plugins;
 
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
+  preInstall = ''
+    # buildbot tries to import 'buildslaves' but does not
+    # include the module in it's package, so get rid of those references
+    sed -i.bak -e '66,$d' buildbot/test/__init__.py
+    sed -i.bak -e '506,$d' buildbot/test/unit/test_worker_base.py
+    sed -i.bak -e '648,$d' buildbot/test/unit/test_worker_ec2.py
+    sed -i.bak -e '289,$d' buildbot/test/unit/test_worker_libvirt.py
+    sed -i.bak -e '190,$d' buildbot/test/unit/test_worker_openstack.py
+    sed -i.bak -e '60,84d' buildbot/test/integration/test_configs.py
 
-  postInstall = ''
-    mkdir -p "$out/share/man/man1"
-    cp docs/buildbot.1 "$out/share/man/man1"
+    # writes out a file that can't be read properly
+    sed -i.bak -e '69,84d' buildbot/test/unit/test_www_config.py
   '';
 
   meta = with stdenv.lib; {
     homepage = http://buildbot.net/;
-    license = stdenv.lib.licenses.gpl2Plus;
-    # Of course, we don't really need that on NixOS.  :-)
     description = "Continuous integration system that automates the build/test cycle";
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
+    maintainers = with maintainers; [ nand0p ryansydnor ];
     platforms = platforms.all;
   };
 })
diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
new file mode 100644
index 000000000000..17d79b154d18
--- /dev/null
+++ b/pkgs/development/tools/build-managers/buildbot/plugins.nix
@@ -0,0 +1,91 @@
+{ stdenv,
+  fetchurl,
+  pythonPackages
+}:
+
+let
+  buildbot-pkg = pythonPackages.buildPythonPackage rec {
+    name = "buildbot-pkg-${version}";
+    version = "0.9.0rc2";
+
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/95/47/1fef931d410cc24127564c2e193e7c1c184f5c5f481930f77c6d6840cfab/${name}.tar.gz";
+      sha256 = "01wc9bmqq1rfayqnjm7rkjhbcj7h6ah4vv10s6hglnq9s4axvxp6";
+    };
+
+    propagatedBuildInputs = with pythonPackages; [ setuptools ];
+
+    # doesn't seem to break without this...
+    patchPhase = ''
+      sed -i.bak -e '/"setuptools >= 21.2.1",/d' setup.py
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = http://buildbot.net/;
+      description = "Buildbot Packaging Helper";
+      maintainers = with maintainers; [ nand0p ryansydnor ];
+      platforms = platforms.all;
+    };
+  };
+
+in {
+
+  www = pythonPackages.buildPythonPackage rec {
+    name = "buildbot_www-${version}";
+    version = "0.9.0rc2";
+
+    # NOTE: wheel is used due to buildbot circular dependency
+    format = "wheel";
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/e0/d7/f1023cdb7340a15ee1fc9916e87c4d634405a87164a051e2c59bf9d51ef1/${name}-py2-none-any.whl";
+      sha256 = "1006x56x4w4p2mbrzm7jy51c0xxz48lzhdwvx7j4hrjs07mapndj";
+    };
+
+    propagatedBuildInputs = [ buildbot-pkg ];
+
+    meta = with stdenv.lib; {
+      homepage = http://buildbot.net/;
+      description = "Buildbot UI";
+      maintainers = with maintainers; [ nand0p ryansydnor ];
+      platforms = platforms.all;
+    };
+  };
+
+  console-view = pythonPackages.buildPythonPackage rec {
+    name = "buildbot-console-view-${version}";
+    version = "0.9.0rc2";
+
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/f4/51/e24cc1b596e5b262a272cba3687476a13ec7d9ea24bf1f4fd0cd72902bb6/${name}.tar.gz";
+      sha256 = "0970gq1sxnfd0nlrnd3mj25i3cginlw2pj5ffqsd57n5hlqg48ib";
+    };
+
+    propagatedBuildInputs = [ buildbot-pkg ];
+
+    meta = with stdenv.lib; {
+      homepage = http://buildbot.net/;
+      description = "Buildbot Console View Plugin";
+      maintainers = with maintainers; [ nand0p ryansydnor ];
+      platforms = platforms.all;
+    };
+  };
+
+  waterfall-view = pythonPackages.buildPythonPackage rec {
+    name = "buildbot-waterfall-view-${version}";
+    version = "0.9.0rc2";
+
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/c2/21/3895355b05f91977a8b8e5435f85354e927c2ef547a25432a6bacf792a67/${name}.tar.gz";
+      sha256 = "1zybrbbsyplv93zkin8cb3z1bqqr6px4p203ldcpn7lds5s9vk00";
+    };
+
+    propagatedBuildInputs = [ buildbot-pkg ];
+
+    meta = with stdenv.lib; {
+      homepage = http://buildbot.net/;
+      description = "Buildbot Waterfall View Plugin";
+      maintainers = with maintainers; [ nand0p ryansydnor ];
+      platforms = platforms.all;
+    };
+  };
+}
diff --git a/pkgs/development/tools/build-managers/buildbot/worker.nix b/pkgs/development/tools/build-managers/buildbot/worker.nix
new file mode 100644
index 000000000000..4d0d9f59c03b
--- /dev/null
+++ b/pkgs/development/tools/build-managers/buildbot/worker.nix
@@ -0,0 +1,24 @@
+{ stdenv,
+  fetchurl,
+  pythonPackages,
+}:
+
+pythonPackages.buildPythonApplication (rec {
+  name = "buildbot-worker-${version}";
+  version = "0.9.0rc2";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/6a/be/ae80e5e87bc92ac813cd944c08d3b6168090145fc168e7a553e88c07067a/${name}.tar.gz";
+    sha256 = "19l28s2fyzln6nv2ypbdg11xiz7lrjy0n64fzhngfalv61x2bp8j";
+  };
+
+  buildInputs = with pythonPackages; [ setuptoolsTrial mock ];
+  propagatedBuildInputs = with pythonPackages; [ twisted future ];
+
+  meta = with stdenv.lib; {
+    homepage = http://buildbot.net/;
+    description = "Buildbot Worker Daemon";
+    maintainers = with maintainers; [ nand0p ryansydnor ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb682895acbc..3b0ad63209e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6167,7 +6167,7 @@ in
     wxGTK = wxGTK30;
   };
 
-  buildbot = callPackage ../development/tools/build-managers/buildbot {
+  buildbot8 = callPackage ../development/tools/build-managers/buildbot/8.nix {
     inherit (pythonPackages) twisted jinja2 sqlalchemy_migrate_0_7;
     dateutil = pythonPackages.dateutil_1_5;
   };
@@ -6176,6 +6176,16 @@ in
     inherit (pythonPackages) twisted;
   };
 
+  buildbot = callPackage ../development/tools/build-managers/buildbot { };
+  buildbot-worker = callPackage ../development/tools/build-managers/buildbot/worker.nix { };
+  buildbot-plugins = callPackage ../development/tools/build-managers/buildbot/plugins.nix { };
+  buildbot-ui = self.buildbot.override {
+    plugins = with self.buildbot-plugins; [ www ];
+  };
+  buildbot-full = self.buildbot.override {
+    plugins = with self.buildbot-plugins; [ www console-view waterfall-view ];
+  };
+
   buildkite-agent = callPackage ../development/tools/continuous-integration/buildkite-agent { };
 
   byacc = callPackage ../development/tools/parsing/byacc { };
