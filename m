From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keep fallback visudo editor as nano
Date: Sun, 22 Jun 2014 17:54:10 +0000
Message-ID: <3055.patch.fbfdc8e2dcab@nixpkgs.nixlore.dev>
In-Reply-To: <3055@nixpkgs.nixlore.dev>
References: <3055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3055/commits/fbfdc8e2dcabd2bef9011a69b0bb080abc8f7a2a
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index 6324ca0c3e2d..ab46af5a1cd9 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-env-editor"
+    "--with-editor=/run/current-system/sw/bin/nano"
     "--with-rundir=/var/run"
     "--with-vardir=/var/db/sudo"
     "--with-logpath=/var/log/sudo.log"
