From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] google-music-scripts: 3.0.0 -> 4.0.1
Date: Thu, 28 Mar 2019 17:58:57 +0000
Message-ID: <58498.patch.fc433ae9ff7e@nixpkgs.nixlore.dev>
In-Reply-To: <58498@nixpkgs.nixlore.dev>
References: <58498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58498/commits/fc433ae9ff7eb7bd9aa1ba9538ded9038d6ffd0b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12d625f11942d3b227623a6d12db83d69af0d275)
---
 pkgs/tools/audio/google-music-scripts/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
index a718ea557469..ba3437c08cdb 100644
--- a/pkgs/tools/audio/google-music-scripts/default.nix
+++ b/pkgs/tools/audio/google-music-scripts/default.nix
@@ -2,21 +2,22 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "google-music-scripts";
-  version = "3.0.0";
+  version = "4.0.1";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "12risivi11z3shrgs1kpi7x6lvk113cbp3dnczw9mmqhb4mmwviy";
+    sha256 = "5b2e9fdde8781a6d226984f0b61add2415a3804123ceeecb20fcc8527de9389d";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
     appdirs
     audio-metadata
-    click
-    click-default-group
     google-music
+    google-music-proto
     google-music-utils
-    logzero
+    #loguru
+    pendulum
+    natsort
     tomlkit
   ];
 
@@ -28,5 +29,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "A CLI utility for interacting with Google Music";
     license = licenses.mit;
     maintainers = with maintainers; [ jakewaksbaum ];
+    broken = true; # 2019-03-15, missing dependency loguru
   };
 }
