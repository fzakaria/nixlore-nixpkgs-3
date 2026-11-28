From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aioharmony: fix compatibility with slixmpp-1.18.0
Date: Sat, 28 Nov 2026 16:18:58 +0000
Message-ID: <594621.patch.a6137422df76@nixpkgs.nixlore.dev>
In-Reply-To: <594621@nixpkgs.nixlore.dev>
References: <594621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594621/commits/a6137422df76b9449dc6ea11ba14e46932c99510
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5
---
 .../python-modules/aioharmony/default.nix     |  4 ++++
 .../aioharmony/slixmpp-1.18.0-compat.patch    | 22 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioharmony/slixmpp-1.18.0-compat.patch

diff --git a/pkgs/development/python-modules/aioharmony/default.nix b/pkgs/development/python-modules/aioharmony/default.nix
index 2b95c52b143a..eae80579f586 100644
--- a/pkgs/development/python-modules/aioharmony/default.nix
+++ b/pkgs/development/python-modules/aioharmony/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Ry42MfXRII3mSXqpVekTdaUFPmk93rwlOXey8DZMARY=";
   };
 
+  patches = [
+    ./slixmpp-1.18.0-compat.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/aioharmony/slixmpp-1.18.0-compat.patch b/pkgs/development/python-modules/aioharmony/slixmpp-1.18.0-compat.patch
new file mode 100644
index 000000000000..51f26624de22
--- /dev/null
+++ b/pkgs/development/python-modules/aioharmony/slixmpp-1.18.0-compat.patch
@@ -0,0 +1,22 @@
+diff --git a/src/aioharmony/hubconnector_xmpp.py b/src/aioharmony/hubconnector_xmpp.py
+index 4c67362..0118c2b 100644
+--- a/src/aioharmony/hubconnector_xmpp.py
++++ b/src/aioharmony/hubconnector_xmpp.py
+@@ -454,7 +454,7 @@ def message_received(event):
+         # Register our callback.
+         self.register_handler(
+             Callback(
+-                "Listener",
++                "ListenerIq",
+                 MatchXPath(f"{{{self.default_ns}}}iq/{{{DEFAULT_NS}}}oa"),
+                 message_received,
+             )
+@@ -462,7 +462,7 @@ def message_received(event):
+ 
+         self.register_handler(
+             Callback(
+-                "Listener",
++                "ListenerEvent",
+                 MatchXPath(f"{{{self.default_ns}}}message/{{{DEFAULT_NS}}}event"),
+                 message_received,
+             )
