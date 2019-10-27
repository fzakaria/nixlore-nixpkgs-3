From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] sudo: fix structuredAttrs build
Date: Sun, 27 Oct 2019 10:48:47 +0000
Message-ID: <72074.patch.7b4ac7803590@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/7b4ac78035902276de9e32de75f4e18e1a37ae83
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index 842509888b41..40c5a82f53b7 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -45,8 +45,15 @@ stdenv.mkDerivation rec {
       #undef _PATH_MV
       #define _PATH_MV "${coreutils}/bin/mv"
     EOF
-    makeFlags="install_uid=$(id -u) install_gid=$(id -g)"
-    installFlags="sudoers_uid=$(id -u) sudoers_gid=$(id -g) sysconfdir=$out/etc rundir=$TMPDIR/dummy vardir=$TMPDIR/dummy DESTDIR=/"
+    makeFlagsArray+=("install_uid=$(id -u)" "install_gid=$(id -g)")
+    installFlagsArray+=(
+      "sudoers_uid=$(id -u)"
+      "sudoers_gid=$(id -g)"
+      "sysconfdir=$out/etc"
+      "rundir=$TMPDIR/dummy"
+      "vardir=$TMPDIR/dummy"
+      "DESTDIR=/"
+    )
     '';
 
   nativeBuildInputs = [ groff ];
