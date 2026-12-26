From: "generalized abstract nonsense" <funsafemath@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wrappers: fix link in comment
Date: Sat, 26 Dec 2026 20:06:57 +0000
Message-ID: <607745.patch.c1bbf58d7a7d@nixpkgs.nixlore.dev>
In-Reply-To: <607745@nixpkgs.nixlore.dev>
References: <607745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607745/commits/c1bbf58d7a7d75fe8afe5e4e486ae2158fee58d1
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 7d1c24674d09..44bfcb03c4c2 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -348,7 +348,7 @@ in
 
         if [ -L ${wrapperDir} ]; then
           # Atomically replace the symlink
-          # See https://axialcorps.com/2013/07/03/atomically-replacing-files-and-directories/
+          # See https://axialcorps.wordpress.com/2013/07/03/atomically-replacing-files-and-directories/
           old=$(readlink -f ${wrapperDir})
           if [ -e "${wrapperDir}-tmp" ]; then
             rm --force --recursive "${wrapperDir}-tmp"
