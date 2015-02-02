From: "j-keck" <jhyphenkeck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libcap_progs: fix bash path
Date: Mon, 02 Feb 2015 21:10:04 +0000
Message-ID: <6109.patch.73ec7f243f42@nixpkgs.nixlore.dev>
In-Reply-To: <6109@nixpkgs.nixlore.dev>
References: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109/commits/73ec7f243f42185c1a6efb526c0c9d3d3732d6c4
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  * in progs/capsh.c is the bash path hardcoded to '/bin/bash'.
  * this fix removes the absolute path und use 'execvpe' to call 'bash'.
---
 pkgs/os-specific/linux/libcap/progs.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/libcap/progs.nix b/pkgs/os-specific/linux/libcap/progs.nix
index 9b2a8b69c3ca..ae4446c82e6c 100644
--- a/pkgs/os-specific/linux/libcap/progs.nix
+++ b/pkgs/os-specific/linux/libcap/progs.nix
@@ -10,8 +10,11 @@ stdenv.mkDerivation rec {
   buildInputs = [ libcap ];
 
   prePatch = ''
-    BASH=$(type -tp bash)
-    substituteInPlace progs/capsh.c --replace "/bin/bash" "$BASH"
+    # use relative bash path
+    substituteInPlace progs/capsh.c --replace "/bin/bash" "bash"
+
+    # ensure capsh can find bash in $PATH
+    substituteInPlace progs/capsh.c --replace execve execvpe
   '';
 
   preConfigure = "cd progs";
