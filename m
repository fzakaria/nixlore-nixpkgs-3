From: "generalized abstract nonsense" <funsafemath@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vmware-host: fix link in comment
Date: Sat, 26 Dec 2026 20:06:58 +0000
Message-ID: <607745.patch.eab5c7382d85@nixpkgs.nixlore.dev>
In-Reply-To: <607745@nixpkgs.nixlore.dev>
References: <607745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607745/commits/eab5c7382d85cb9e467ab341b87711d8811f3acc
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vmware-host.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
index 3240201de482..1358f17ffa53 100644
--- a/nixos/modules/virtualisation/vmware-host.nix
+++ b/nixos/modules/virtualisation/vmware-host.nix
@@ -133,7 +133,7 @@ in
         ${lib.concatStringsSep "\n" vmwareWrappers}
         if [ -L ${wrapperDir} ]; then
           # Atomically replace the symlink
-          # See https://axialcorps.com/2013/07/03/atomically-replacing-files-and-directories/
+          # See https://axialcorps.wordpress.com/2013/07/03/atomically-replacing-files-and-directories/
           old=$(readlink -f ${wrapperDir})
           if [ -e "${wrapperDir}-tmp" ]; then
             rm --force --recursive "${wrapperDir}-tmp"
