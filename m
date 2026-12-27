From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.discogs-client: rename to python3-discogs-client
Date: Sun, 27 Dec 2026 21:12:08 +0000
Message-ID: <608224.patch.793e223e9acc@nixpkgs.nixlore.dev>
In-Reply-To: <608224@nixpkgs.nixlore.dev>
References: <608224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608224/commits/793e223e9acc0c40ce2e6e4889dbae3e8902d003
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python project name and PyPi name are 'python3-discogs-client'
---
 .../python-modules/beets/default.nix          |  4 +-
 .../python-modules/discogs-client/default.nix | 40 -------------------
 .../python3-discogs-client/default.nix        | 40 +++++++++++++++++++
 .../home-assistant/component-packages.nix     |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 6 files changed, 46 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/discogs-client/default.nix
 create mode 100644 pkgs/development/python-modules/python3-discogs-client/default.nix

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 43ea4304fa78..cd37846d75f3 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -59,7 +59,6 @@
   beautifulsoup4,
   chromaprint,
   dbus-python,
-  discogs-client,
   ffmpeg,
   flac,
   flask,
@@ -71,6 +70,7 @@
   mp3gain,
   mp3val,
   python-mpd2,
+  python3-discogs-client,
   pyacoustid,
   pylast,
   pyxdg,
@@ -312,7 +312,7 @@ buildPythonPackage (finalAttrs: {
         };
         discogs = {
           propagatedBuildInputs = [
-            discogs-client
+            python3-discogs-client
             requests
           ];
           singlePluginTest.config = {
diff --git a/pkgs/development/python-modules/discogs-client/default.nix b/pkgs/development/python-modules/discogs-client/default.nix
deleted file mode 100644
index 25c5721cef31..000000000000
--- a/pkgs/development/python-modules/discogs-client/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-  oauthlib,
-  python-dateutil,
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "python3-discogs-client";
-  version = "2.10";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "joalla";
-    repo = "discogs_client";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-1Dx0KSYP15+izEfNSGfEw8lpjqSQPuhQkGntRA4srmo=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    oauthlib
-    python-dateutil
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "discogs_client" ];
-
-  meta = {
-    description = "Unofficial Python API client for Discogs";
-    homepage = "https://github.com/joalla/discogs_client";
-    changelog = "https://github.com/joalla/discogs_client/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/development/python-modules/python3-discogs-client/default.nix b/pkgs/development/python-modules/python3-discogs-client/default.nix
new file mode 100644
index 000000000000..25c5721cef31
--- /dev/null
+++ b/pkgs/development/python-modules/python3-discogs-client/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  oauthlib,
+  python-dateutil,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python3-discogs-client";
+  version = "2.10";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "joalla";
+    repo = "discogs_client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1Dx0KSYP15+izEfNSGfEw8lpjqSQPuhQkGntRA4srmo=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    oauthlib
+    python-dateutil
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "discogs_client" ];
+
+  meta = {
+    description = "Unofficial Python API client for Discogs";
+    homepage = "https://github.com/joalla/discogs_client";
+    changelog = "https://github.com/joalla/discogs_client/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ee92e5f24cac..5316051e62b7 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1628,7 +1628,7 @@
       ];
     "discogs" =
       ps: with ps; [
-        discogs-client
+        python3-discogs-client
       ];
     "discord" =
       ps: with ps; [
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d0c87cfb3d08..c387956404d8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -212,6 +212,7 @@ mapAliases {
   dictpath = throw "'dictpath' has been renamed to/replaced by 'pathable'"; # Converted to throw 2025-10-29
   diff_cover = throw "'diff_cover' has been renamed to/replaced by 'diff-cover'"; # Converted to throw 2025-10-29
   digital-ocean = throw "'digital-ocean' has been renamed to/replaced by 'python-digitalocean'"; # Converted to throw 2025-10-29
+  discogs-client = throw "'discogs-client' has been renamed to 'python3-discogs-client'"; # Added 2026-12-27
   discogs_client = throw "'discogs_client' has been renamed to/replaced by 'discogs-client'"; # Converted to throw 2025-10-29
   distutils-extra = python-distutils-extra; # added 2026-11-25
   distutils_extra = throw "'distutils_extra' has been renamed to/replaced by 'distutils-extra'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16ac5c4399ed..66de5f987a01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4554,8 +4554,6 @@ self: super: with self; {
 
   discid = callPackage ../development/python-modules/discid { };
 
-  discogs-client = callPackage ../development/python-modules/discogs-client { };
-
   discord-webhook = callPackage ../development/python-modules/discord-webhook { };
 
   discordpy = callPackage ../development/python-modules/discordpy { };
@@ -17805,6 +17803,8 @@ self: super: with self; {
 
   python3-application = callPackage ../development/python-modules/python3-application { };
 
+  python3-discogs-client = callPackage ../development/python-modules/python3-discogs-client { };
+
   python3-eventlib = callPackage ../development/python-modules/python3-eventlib { };
 
   python3-gnutls = callPackage ../development/python-modules/python3-gnutls { };
