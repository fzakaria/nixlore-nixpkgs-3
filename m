From: "Martin Geisler" <martin@geisler.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pex: handle sources from /nix/store
Date: Thu, 23 Aug 2018 09:48:19 +0000
Message-ID: <45497.patch.dc43acbd7c6a@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497/commits/dc43acbd7c6a66dc612648f91400c94777655125
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The files in /nix/store are all back-dated to 1970, and this breaks
pex when it tries to generate wheels: wheels are really zip files, and
the zip file format does not support dates before 1980.

This is normally handled by setting SOURCE_DATE_EPOCH when building
the Nix package. However, pex will invoke further Python interpreters
at runtime in calls like this:

  $ python setup.py bdist_wheel

We thus need to ensure that it passes the SOURCE_DATE_EPOCH variable
onto those interpreters. The date of the wheels will be fixed at 1980.
---
 pkgs/development/python-modules/pex/default.nix   |  1 +
 .../pex/set-source-date-epoch.patch               | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/pex/set-source-date-epoch.patch

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index bffb262374b3..a818ae8d45ec 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage rec {
     substituteInPlace setup.py --replace 'WHEEL_REQUIREMENT,' '"wheel",'
   '';
 
+  patches = [ ./set-source-date-epoch.patch ];
 
   meta = {
     description = "A library and tool for generating .pex (Python EXecutable) files";
diff --git a/pkgs/development/python-modules/pex/set-source-date-epoch.patch b/pkgs/development/python-modules/pex/set-source-date-epoch.patch
new file mode 100644
index 000000000000..073be2e336d4
--- /dev/null
+++ b/pkgs/development/python-modules/pex/set-source-date-epoch.patch
@@ -0,0 +1,15 @@
+--- a/pex/interpreter.py	2018-07-30 12:06:51.000000000 +0200
++++ b/pex/interpreter.py	2018-07-30 12:06:40.000000000 +0200
+@@ -451,6 +451,12 @@
+     # installation of 2.7 breaks.
+     env_copy = os.environ.copy()
+     env_copy.pop('MACOSX_DEPLOYMENT_TARGET', None)
++    # Tell bdist_wheel to use a date of 1980 for files added to
++    # wheels. This is to avoid "ValueError: ZIP does not support
++    # timestamps before 1980" when pex calls bdist_wheel on sources
++    # from /nix/store. See:
++    # https://nixos.org/nixpkgs/manual/#python-setup.py-bdist_wheel-cannot-create-.whl
++    env_copy['SOURCE_DATE_EPOCH'] = '315532800'
+     return env_copy
+ 
+   @classmethod
