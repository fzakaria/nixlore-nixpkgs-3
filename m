From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-qt, aw-watcher-afk, aw-watcher-window: dont check python metadata
Date: Sat, 26 Dec 2026 18:29:46 +0000
Message-ID: <607726.patch.57c036d93099@nixpkgs.nixlore.dev>
In-Reply-To: <607726@nixpkgs.nixlore.dev>
References: <607726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607726/commits/57c036d93099c972cae42501436dcd5660e165b6
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes activitywatch.

Upstream doesn't seem to bother giving each of these python packages a
meaningful version.

The version numbers that *are* listed in the variosu `pyproject.toml`s
have nothing to do with the version of ActivityWatch itself, and have
not been bumped in ~7 years.
---
 pkgs/applications/office/activitywatch/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index 4335838e8981..a8b1e711010b 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -49,6 +49,9 @@ rec {
 
     pythonImportsCheck = [ "aw_watcher_afk" ];
 
+    # This python package's version does not match ActivityWatch's version
+    dontCheckPythonMetadata = true;
+
     meta = {
       description = "Watches keyboard and mouse activity to determine if you are AFK or not (for use with ActivityWatch)";
       homepage = "https://github.com/ActivityWatch/aw-watcher-afk";
@@ -78,6 +81,9 @@ rec {
 
     pythonImportsCheck = [ "aw_watcher_window" ];
 
+    # This python package's version does not match ActivityWatch's version
+    dontCheckPythonMetadata = true;
+
     meta = {
       description = "Cross-platform window watcher (for use with ActivityWatch)";
       homepage = "https://github.com/ActivityWatch/aw-watcher-window";
@@ -146,6 +152,9 @@ rec {
 
     pythonImportsCheck = [ "aw_qt" ];
 
+    # This python package's version does not match ActivityWatch's version
+    dontCheckPythonMetadata = true;
+
     meta = {
       description = "Tray icon that manages ActivityWatch processes, built with Qt";
       homepage = "https://github.com/ActivityWatch/aw-qt";
