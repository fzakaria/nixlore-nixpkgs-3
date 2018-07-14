From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] WIP: Adds hacky patch to whither to work around a bug.
Date: Sat, 14 Jul 2018 17:55:44 +0000
Message-ID: <43536.patch.a0739554aaf5@nixpkgs.nixlore.dev>
In-Reply-To: <43536@nixpkgs.nixlore.dev>
References: <43536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43536/commits/a0739554aaf54cf058e663a725f00c83df89103c
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../whither/5.11_hacky_fix.patch              | 41 +++++++++++++++++++
 .../python-modules/whither/default.nix        |  7 ++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/whither/5.11_hacky_fix.patch

diff --git a/pkgs/development/python-modules/whither/5.11_hacky_fix.patch b/pkgs/development/python-modules/whither/5.11_hacky_fix.patch
new file mode 100644
index 000000000000..c7a9539dc6ae
--- /dev/null
+++ b/pkgs/development/python-modules/whither/5.11_hacky_fix.patch
@@ -0,0 +1,41 @@
+diff --git a/whither/toolkits/qt/web_container.py b/whither/toolkits/qt/web_container.py
+index d2c846e..74fa55b 100644
+--- a/whither/toolkits/qt/web_container.py
++++ b/whither/toolkits/qt/web_container.py
+@@ -50,7 +50,7 @@ from PyQt5.QtCore import (
+ # This Library
+ from whither.base.objects import WebContainer
+ from .devtools import DevTools
+-from .interceptor import QtUrlRequestInterceptor
++#from .interceptor import QtUrlRequestInterceptor
+ 
+ 
+ # Typing Helpers
+@@ -82,7 +82,7 @@ class QtWebContainer(WebContainer):
+             os.environ['QTWEBENGINE_REMOTE_DEBUGGING'] = '12345'
+ 
+         self.profile = QWebEngineProfile.defaultProfile()
+-        self.interceptor = QtUrlRequestInterceptor()
++        #self.interceptor = QtUrlRequestInterceptor()
+ 
+         self.view = QWebEngineView(parent=self._main_window.widget)
+         self.page = self.view.page()
+@@ -98,8 +98,8 @@ class QtWebContainer(WebContainer):
+         if not self._config.context_menu.enabled:
+             self.view.setContextMenuPolicy(Qt.PreventContextMenu)
+ 
+-        if not self._config.allow_remote_urls:
+-            self.profile.setRequestInterceptor(self.interceptor)
++        #if not self._config.allow_remote_urls:
++        #    self.profile.setRequestInterceptor(self.interceptor)
+ 
+         if self._config.entry_point.autoload:
+             self.initialize_bridge_objects()
+@@ -168,6 +168,7 @@ class QtWebContainer(WebContainer):
+         url = url if url else self._config.entry_point.url
+ 
+         if 'http' not in url and not os.path.exists(url):
++            self.logger.debug(f'Could not load url "{url}".')
+             self.page.setHtml(DEFAULT_ENTRY_POINT)
+             return
+ 
diff --git a/pkgs/development/python-modules/whither/default.nix b/pkgs/development/python-modules/whither/default.nix
index cb4ad2beab24..44e3880215d9 100644
--- a/pkgs/development/python-modules/whither/default.nix
+++ b/pkgs/development/python-modules/whither/default.nix
@@ -14,6 +14,13 @@ buildPythonPackage rec {
     sha256 = "07ybxf5280dq6ismmm38r6xkd4s395l3yi3h0df5ff41da0ra93h";
   };
 
+  patches = [
+    # Qt 5.11 "broke file:// url access".
+    #  → https://github.com/Antergos/whither/commit/bf4000dbd8c0963528c17419d0ccb6395fd8bb47
+    # Disables the interceptor meanwhile.
+    # (This will need to be fixed by upstream before this gets in nixpkgs imho)
+    ./5.11_hacky_fix.patch
+  ];
 
   propagatedBuildInputs = [
     ruamel_yaml
