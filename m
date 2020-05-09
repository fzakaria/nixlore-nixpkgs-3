From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] kernel: keep signing certificates
Date: Sat, 09 May 2020 20:26:12 +0000
Message-ID: <87426.patch.14b711cb6d42@nixpkgs.nixlore.dev>
In-Reply-To: <87426@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426/commits/14b711cb6d42d8f128168a36dcdb5840411c6593
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index c2f137183082..e1d4c731af6a 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -236,6 +236,14 @@ let
         # from drivers/ in the future; it adds 50M to keep all of its
         # headers on 3.10 though.
 
+        # Keep generated certificates to sign out of tree modules
+        mkdir -p $dev/lib/modules/${modDirVersion}/build/certs
+        for f in certs/signing_key.pem certs/signing_key.x509; do
+          if [ -f "$buildRoot/$f" ]; then
+            cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/certs
+          fi
+        done
+
         chmod u+w -R ..
         arch=$(cd $dev/lib/modules/${modDirVersion}/build/arch; ls)
 
