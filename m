From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] limnoria: move to top-level
Date: Tue, 01 Dec 2026 00:05:11 +0000
Message-ID: <595870.patch.29f2ee9b2d5f@nixpkgs.nixlore.dev>
In-Reply-To: <595870@nixpkgs.nixlore.dev>
References: <595870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595870/commits/29f2ee9b2d5f133bf0058bcb86886ea399e545ca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an application, not a library.
---
 nixos/modules/services/networking/supybot.nix | 11 +++-
 pkgs/by-name/li/limnoria/package.nix          | 60 +++++++++++++++++
 .../python-modules/limnoria/default.nix       | 64 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 68 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/li/limnoria/package.nix
 delete mode 100644 pkgs/development/python-modules/limnoria/default.nix

diff --git a/nixos/modules/services/networking/supybot.nix b/nixos/modules/services/networking/supybot.nix
index f05e1fe30112..ab5863dd94b1 100644
--- a/nixos/modules/services/networking/supybot.nix
+++ b/nixos/modules/services/networking/supybot.nix
@@ -11,7 +11,9 @@ let
   cfg = config.services.supybot;
   isStateDirHome = hasPrefix "/home/" cfg.stateDir;
   isStateDirVar = cfg.stateDir == "/var/lib/supybot";
-  pyEnv = pkgs.python3.withPackages (p: [ p.limnoria ] ++ (cfg.extraPackages p));
+  package = pkgs.limnoria.override {
+    inherit (cfg) extraPackages;
+  };
 in
 {
   options = {
@@ -85,7 +87,7 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.python3Packages.limnoria ];
+    environment.systemPackages = [ package ];
 
     users.users.supybot = {
       uid = config.ids.uids.supybot;
@@ -111,8 +113,11 @@ in
 
       startLimitIntervalSec = 5 * 60; # 5 min
       startLimitBurst = 1;
+      environment = {
+        inherit (package) PYTHONPATH;
+      };
       serviceConfig = {
-        ExecStart = "${pyEnv}/bin/supybot ${cfg.stateDir}/supybot.cfg";
+        ExecStart = "${lib.getExe package} ${cfg.stateDir}/supybot.cfg";
         PIDFile = "/run/supybot.pid";
         User = "supybot";
         Group = "supybot";
diff --git a/pkgs/by-name/li/limnoria/package.nix b/pkgs/by-name/li/limnoria/package.nix
new file mode 100644
index 000000000000..ce711f54cbf4
--- /dev/null
+++ b/pkgs/by-name/li/limnoria/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  extraPackages ? ps: [ ],
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "limnoria";
+  version = "2026.12.19";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-6YYi4XgN+fcRKfjly2HKSPkBieUE0Pggq7h8YzpoQbs=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version=version" 'version="${finalAttrs.version}"'
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    chardet
+    cryptography
+    feedparser
+    mock
+    pysocks
+    python-dateutil
+    python-gnupg
+  ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  checkPhase = ''
+    runHook preCheck
+    export PATH="$PATH:$out/bin";
+    supybot-test test -v --no-network
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    # full backwards compat with supybot, its predecessor
+    "supybot"
+  ];
+
+  passthru.PYTHONPATH = python3Packages.makePythonPath (
+    finalAttrs.passthru.dependencies ++ (extraPackages python3Packages)
+  );
+
+  meta = {
+    description = "Multipurpose Python IRC bot, designed for flexibility and robustness.";
+    homepage = "https://github.com/ProgVal/Limnoria";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.hexa ];
+    mainProgram = "limnoria";
+  };
+})
diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
deleted file mode 100644
index ddfc22dfe8e0..000000000000
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  setuptools,
-  chardet,
-  cryptography,
-  feedparser,
-  fetchPypi,
-  mock,
-  pysocks,
-  pytestCheckHook,
-  python-dateutil,
-  python-gnupg,
-  pytz,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "limnoria";
-  version = "2026.12.19";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-6YYi4XgN+fcRKfjly2HKSPkBieUE0Pggq7h8YzpoQbs=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "version=version" 'version="${finalAttrs.version}"'
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    chardet
-    cryptography
-    feedparser
-    mock
-    pysocks
-    python-dateutil
-    python-gnupg
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  checkPhase = ''
-    runHook preCheck
-    export PATH="$PATH:$out/bin";
-    supybot-test test -v --no-network
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [
-    # Uses the same names as Supybot
-    "supybot"
-  ];
-
-  meta = {
-    description = "Modified version of Supybot, an IRC bot";
-    homepage = "https://github.com/ProgVal/Limnoria";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 806fdc14db40..465109afd921 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10170,8 +10170,6 @@ self: super: with self; {
 
   limits = callPackage ../development/python-modules/limits { };
 
-  limnoria = callPackage ../development/python-modules/limnoria { };
-
   line-profiler = callPackage ../development/python-modules/line-profiler { };
 
   linear-operator = callPackage ../development/python-modules/linear-operator { };
