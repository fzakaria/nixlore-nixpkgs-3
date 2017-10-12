From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat-xmpp: init at 2017-08-30
Date: Thu, 12 Oct 2017 20:51:57 +0000
Message-ID: <30367.patch.4ce42a40c155@nixpkgs.nixlore.dev>
In-Reply-To: <30367@nixpkgs.nixlore.dev>
References: <30367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30367/commits/4ce42a40c1556832f7b268fcbc70ba1c9fe7bf38
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../weechat-xmpp/default.nix                  | 35 +++++++++++++++++++
 .../weechat-xmpp/libpath.patch                | 16 +++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/weechat-xmpp/default.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/weechat-xmpp/libpath.patch

diff --git a/pkgs/applications/networking/instant-messengers/weechat-xmpp/default.nix b/pkgs/applications/networking/instant-messengers/weechat-xmpp/default.nix
new file mode 100644
index 000000000000..8c7e80b3ff8d
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/weechat-xmpp/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, xmpppy }:
+
+stdenv.mkDerivation {
+  name = "weechat-jabber-2017-08-30";
+
+  src = fetchFromGitHub {
+    repo = "weechat-xmpp";
+    owner = "sleduc";
+    sha256 = "0s02xs0ynld9cxxzj07al364sfglyc5ir1i82133mq0s8cpphnxv";
+    rev = "8f6c21f5a160c9318c7a2d8fd5dcac7ab2e0d843";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp jabber.py $out/share/jabber.py
+  '';
+
+  buildInputs = [ xmpppy ];
+
+  postPatch = ''
+    substituteInPlace jabber.py \
+      --replace "__NIX_OUTPUT__" "${xmpppy}/lib/python2.7/site-packages"
+  '';
+
+  patches = [
+    ./libpath.patch
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A fork of the jabber plugin for weechat";
+    homepage = "https://github.com/sleduc/weechat-xmpp";
+    maintainers = with maintainers; [ ma27 ];
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/weechat-xmpp/libpath.patch b/pkgs/applications/networking/instant-messengers/weechat-xmpp/libpath.patch
new file mode 100644
index 000000000000..d3faab33a8e5
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/weechat-xmpp/libpath.patch
@@ -0,0 +1,16 @@
+diff --git a/jabber.py b/jabber.py
+index 27006a3..e53c2c0 100644
+--- a/jabber.py
++++ b/jabber.py
+@@ -95,6 +95,11 @@ SCRIPT_COMMAND = SCRIPT_NAME
+ import re
+ import warnings
+ 
++import sys
++
++sys.path.append('__NIX_OUTPUT__')
++
++
+ import_ok = True
+ 
+ try:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd3eef00f037..2f7461305062 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17017,6 +17017,8 @@ with pkgs;
     inherit (luaPackages) cjson;
   };
 
+  weechat-xmpp = callPackage ../applications/networking/instant-messengers/weechat-xmpp {};
+
   westonLite = callPackage ../applications/window-managers/weston {
     pango = null;
     freerdp = null;
