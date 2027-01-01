From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg-server: fix resets on unauthorized clients
Date: Fri, 01 Jan 2027 00:36:30 +0000
Message-ID: <609995.patch.7ffb57c93e91@nixpkgs.nixlore.dev>
In-Reply-To: <609995@nixpkgs.nixlore.dev>
References: <609995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609995/commits/7ffb57c93e91184733931d419b088e6e71b95b14
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the nspawn X11 tests' -noreset workaround with the merged
upstream fix.

https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/2381

(cherry picked from commit 1370dbb3adeae61ba83d08c41629fa313eb2dba2)
---
 nixos/tests/common/x11.nix              | 6 ------
 pkgs/by-name/xo/xorg-server/package.nix | 7 +++++++
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index 2082ff00e1c8..b5a8dee683a1 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -31,12 +31,6 @@ in
       displayManager.lightdm.extraConfig = ''
         logind-check-graphical = false
       '';
-
-      # `wait_for_x()` establishing a connection that is being teared down
-      # before having any other connection to X11 causes the X server to reset
-      # itself. This flag prevents that behavior.
-      # Context: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6593586095
-      displayManager.xserverArgs = lib.mkAfter [ "-noreset" ];
     })
   ];
 
diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 2716098d017c..040182f60615 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -81,6 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/a10192e7c3237a707e9bb712a566e2f14415dddd.patch";
       hash = "sha256-vtloUZrdtQ9L56KhNy7m3praW9KmeMmwVGM+rX5EmUw=";
     })
+    # Avoid resetting the server when its first client fails authorization.
+    # https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/2381
+    (fetchpatch {
+      name = "avoid-reset-after-rejecting-first-client.patch";
+      url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/635a1ab6ebab6afe45c38dd89de87f36c7cc7f6b.patch";
+      hash = "sha256-sQDwd0ZVOCl51bacfnoEMxCClkc7iQtE//Rp6jk2/7E=";
+    })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     ./darwin/bundle_main.patch
