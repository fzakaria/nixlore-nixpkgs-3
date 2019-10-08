From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qtbase: Abort build if dependency does not use Qt's mkDerivation
Date: Tue, 08 Oct 2019 01:08:59 +0000
Message-ID: <70691.patch.b82ebbe8f5d0@nixpkgs.nixlore.dev>
In-Reply-To: <70691@nixpkgs.nixlore.dev>
References: <70691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70691/commits/b82ebbe8f5d0d7734e936047bfb844a4bcbc28ab
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh          | 10 ++++++++++
 pkgs/development/libraries/qt-5/mkDerivation.nix       |  3 +++
 pkgs/development/libraries/qt-5/qtModule.nix           |  3 +++
 3 files changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 436c2e1d032a..284a99830b85 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -1,3 +1,13 @@
+if [ -z "$_qt_mkDerivation" ]
+then
+    cat >&2 <<EOF
+Did not detect supported mkDerivation. Build aborted!
+
+Please refer to the Nixpkgs manual section 'Support for specific programming languages and frameworks/Qt'.
+EOF
+    exit 1
+fi
+
 qtPluginPrefix=@qtPluginPrefix@
 qtQmlPrefix=@qtQmlPrefix@
 qtDocPrefix=@qtDocPrefix@
diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
index 95357c096dfd..b47d0e729b2c 100644
--- a/pkgs/development/libraries/qt-5/mkDerivation.nix
+++ b/pkgs/development/libraries/qt-5/mkDerivation.nix
@@ -9,6 +9,9 @@ args:
 let
   args_ = {
 
+    # Satisfy the mkDerivation check in the setup hook of qtbase.
+    _qt_mkDerivation = true;
+
     qmakeFlags = [ ("CONFIG+=" + (if debug then "debug" else "release")) ]
               ++ (args.qmakeFlags or []);
 
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 5003205ef37d..4a074f9125db 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -17,6 +17,9 @@ mkDerivation (args // {
   inherit src;
   patches = args.patches or patches.${name} or [];
 
+  # Satisfy the mkDerivation check in the setup hook of qtbase.
+  _qt_mkDerivation = true;
+
   nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl self.qmake ];
   propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
 
