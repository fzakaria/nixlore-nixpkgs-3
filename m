From: "Anton Fedotov" <ad.fedotov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: create symlinks to gcc utils in ccache-links bin directory
Date: Wed, 29 Jul 2015 09:11:51 +0000
Message-ID: <9039.patch.16aadf2d7902@nixpkgs.nixlore.dev>
In-Reply-To: <9039@nixpkgs.nixlore.dev>
References: <9039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9039/commits/16aadf2d79025de6a9888a81991909859c4a2f91
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ccache/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index 0762d175e89d..f41969ebb43e 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation {
         EOF
           chmod +x $out/bin/g++
         fi
+        for executable in $(ls ${gcc.cc}/bin); do
+          if [ ! -x "$out/bin/$executable" ]; then
+            ln -s ${gcc.cc}/bin/$executable $out/bin/$executable
+          fi
+        done
       '');
   };
 
