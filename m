From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshguard: fix updateScript
Date: Wed, 30 Dec 2026 06:43:18 +0000
Message-ID: <609317.patch.efab3d4887f7@nixpkgs.nixlore.dev>
In-Reply-To: <609317@nixpkgs.nixlore.dev>
References: <609317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609317/commits/efab3d4887f783774803f83464ba189c04565111
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update cannot list versions for the SourceForge tarball.
Read the upstream git tags instead.

Assisted-by: Claude Code
---
 pkgs/by-name/ss/sshguard/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshguard/package.nix b/pkgs/by-name/ss/sshguard/package.nix
index c76670232999..5a0849f829dd 100644
--- a/pkgs/by-name/ss/sshguard/package.nix
+++ b/pkgs/by-name/ss/sshguard/package.nix
@@ -6,7 +6,7 @@
   bison,
   flex,
   expect,
-  nix-update-script,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--sysconfdir=/etc" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater {
+    url = "https://bitbucket.org/sshguard/sshguard.git";
+    rev-prefix = "v";
+  };
 
   meta = {
     description = "Protects hosts from brute-force attacks";
