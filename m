From: "generalized abstract nonsense" <funsafemath@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nixos/wrappers: fix link in comment
Date: Thu, 24 Dec 2026 09:06:44 +0000
Message-ID: <606823.patch.c1bbf58d7a7d@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/c1bbf58d7a7d75fe8afe5e4e486ae2158fee58d1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090644.EOQk_-VnGrcxyoQuEb_JMR7pH2xpdSACJWxqMctUJQM@z>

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
