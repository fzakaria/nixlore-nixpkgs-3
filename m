From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] darwin: fix typos in install scripts
Date: Wed, 02 Jan 2019 19:43:57 +0000
Message-ID: <53230.patch.f283145308ae@nixpkgs.nixlore.dev>
In-Reply-To: <53230@nixpkgs.nixlore.dev>
References: <53230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53230/commits/f283145308aec6aa9a8c3c6cbd4864718ccb7c53
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes some issues in my commits in:

- basic_cmds
- network_cmds
---
 .../darwin/apple-source-releases/basic_cmds/default.nix         | 2 +-
 .../darwin/apple-source-releases/network_cmds/default.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
index 8d44a17f6ed4..f646e57549ea 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
@@ -15,7 +15,7 @@ appleDerivation rec {
   installPhase = ''
     for f in Products/Release/*; do
       if [ -f $f ]; then
-        install -D $file $out/usr/bin/$(basename $f)
+        install -D $f $out/usr/bin/$(basename $f)
       fi
     done
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix
index 9dc5150ac2f5..8e69cb4bfa7e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix
@@ -23,7 +23,7 @@ appleDerivation rec {
     for f in Products/Release/*; do
       if [ -f $f ]; then
         install -D $file $out/bin/$(basename $f)
-      done
+      fi
     done
 
     for n in 1 5; do
