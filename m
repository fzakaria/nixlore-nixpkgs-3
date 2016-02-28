From: "Dan Connolly" <dckc@madmode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] use pythonPackages rather than pyPackages
Date: Sun, 28 Feb 2016 00:28:28 +0000
Message-ID: <13523.patch.7304bb79a27f@nixpkgs.nixlore.dev>
In-Reply-To: <13523@nixpkgs.nixlore.dev>
References: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523/commits/7304bb79a27fb95df582e90dd0a6bacad934cc0d
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as suggested by @FRidh
---
 pkgs/applications/version-management/tortoisehg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
index 764a0c91fde3..1f0baddafc1f 100644
--- a/pkgs/applications/version-management/tortoisehg/default.nix
+++ b/pkgs/applications/version-management/tortoisehg/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, mercurial, pyPackages ? pkgs.python27Packages }:
+{ pkgs, lib, mercurial, pythonPackages ? pkgs.python27Packages }:
 
 pkgs.buildPythonApplication rec {
     name = "tortoisehg-${version}";
@@ -11,9 +11,9 @@ pkgs.buildPythonApplication rec {
     };
 
     pythonPath = [ pkgs.pyqt4 mercurial ]
-       ++ (with pyPackages; [qscintilla iniparse]);
+       ++ (with pythonPackages; [qscintilla iniparse]);
 
-    propagatedBuildInputs = with pyPackages; [ qscintilla iniparse ];
+    propagatedBuildInputs = with pythonPackages; [ qscintilla iniparse ];
 
     doCheck = false;
 
