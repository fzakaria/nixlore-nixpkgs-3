From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] style cleanup
Date: Fri, 16 May 2014 07:46:35 +0000
Message-ID: <2669.patch.c8f41b2b4fdb@nixpkgs.nixlore.dev>
In-Reply-To: <2669@nixpkgs.nixlore.dev>
References: <2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2669/commits/c8f41b2b4fdb476aa306516c31a2e39eb753f7ee
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/primus/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/primus/default.nix b/pkgs/tools/X11/primus/default.nix
index 64c87ef37ec8..35649fcee699 100644
--- a/pkgs/tools/X11/primus/default.nix
+++ b/pkgs/tools/X11/primus/default.nix
@@ -11,8 +11,9 @@ let
 ''
   export LD_LIBRARY_PATH=${ld_path}
   # see: https://github.com/amonakov/primus/issues/138
-  # I think the intel driver barfs when the pixel buffers try to read from the source memory
-  # directly. This causes an indirection through textures which appears to avoid issues.
+  # I think the intel driver dies when the pixel buffers try to read from the source memory
+  # directly. Setting PRIMUS_UPLOAD causes an indirection through textures which appears to avoid
+  # this issue.
   export PRIMUS_UPLOAD=1
   exec "$@"
 '';
