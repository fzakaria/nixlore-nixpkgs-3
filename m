From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] sudo: add sssd to the function call
Date: Mon, 02 Oct 2017 16:34:11 +0000
Message-ID: <30025.patch.2edb594c3e99@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/2edb594c3e9926ddc3890af14d1b1926a3f2f93b
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index a5a5db87f2a6..1b32ad710071 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, coreutils, pam, groff
+{ stdenv, fetchurl, coreutils, pam, groff, sssd
 , sendmailPath ? "/run/wrappers/bin/sendmail"
 , withInsults ? false
 , withSssd ? false
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     installFlags="sudoers_uid=$(id -u) sudoers_gid=$(id -g) sysconfdir=$out/etc rundir=$TMPDIR/dummy vardir=$TMPDIR/dummy"
     '';
 
-  buildInputs = [ coreutils pam groff ] ++ stdenv.lib.optionals withSssd [ sssd ];
+  buildInputs = [ coreutils pam groff ];
 
   enableParallelBuilding = true;
 
