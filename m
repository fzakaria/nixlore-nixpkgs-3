From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/89] meson: 0.44.0 -> 0.44.1
Date: Tue, 27 Feb 2018 14:33:20 +0000
Message-ID: <35868.patch.8510184956ab@nixpkgs.nixlore.dev>
In-Reply-To: <35868@nixpkgs.nixlore.dev>
References: <35868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35868/commits/8510184956abe1c33ac21f5b5dc793bd810d9228
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson -v` and found version 0.44.1
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/meson --version` and found version 0.44.1
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonconf -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonconf --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonintrospect -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesonintrospect --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesontest -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/mesontest --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool -h` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool --help` got 0 exit code
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool -h` and found version 0.44.1
- ran `/nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1/bin/wraptool --help` and found version 0.44.1
- found 0.44.1 with grep in /nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1
- found 0.44.1 in filename of file in /nix/store/gmkqnpmakl8d4hn4id53ifgnxsjsh9sf-meson-0.44.1

cc "@mbe @rasendubi"
---
 pkgs/development/tools/build-managers/meson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 5db0bce21f79..4a0caa9c6cd0 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -1,12 +1,12 @@
 { lib, python3Packages }:
 python3Packages.buildPythonApplication rec {
-  version = "0.44.0";
+  version = "0.44.1";
   pname = "meson";
   name = "${pname}-${version}";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1rpqp9iwbvr4xvfdh3iyfh1ha274hbb66jbgw3pa5a73x4d4ilqn";
+    sha256 = "0g61igahac0d1nrm190jik28h04pickvf2lybdkqjkg2bc8xhq5h";
   };
 
   postFixup = ''
