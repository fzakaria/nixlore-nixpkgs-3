From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] use PRIMUS_UPLOAD to work around intel bug
Date: Fri, 16 May 2014 07:46:34 +0000
Message-ID: <2669.patch.7cb8c5c20a35@nixpkgs.nixlore.dev>
In-Reply-To: <2669@nixpkgs.nixlore.dev>
References: <2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2669/commits/7cb8c5c20a356889e510709778663ff9b9b7f1d9
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/primus/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/X11/primus/default.nix b/pkgs/tools/X11/primus/default.nix
index ca2f45a16a92..64c87ef37ec8 100644
--- a/pkgs/tools/X11/primus/default.nix
+++ b/pkgs/tools/X11/primus/default.nix
@@ -10,6 +10,10 @@ let
   primusrun = writeScript "primusrun"
 ''
   export LD_LIBRARY_PATH=${ld_path}
+  # see: https://github.com/amonakov/primus/issues/138
+  # I think the intel driver barfs when the pixel buffers try to read from the source memory
+  # directly. This causes an indirection through textures which appears to avoid issues.
+  export PRIMUS_UPLOAD=1
   exec "$@"
 '';
 in
