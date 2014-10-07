From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proot: remove self.stdenv.lib
Date: Tue, 07 Oct 2014 14:10:24 +0000
Message-ID: <4412.patch.526b4d9f797e@nixpkgs.nixlore.dev>
In-Reply-To: <4412@nixpkgs.nixlore.dev>
References: <4412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4412/commits/526b4d9f797efd3a3283276cd952dbb7a139e72f
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/proot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
index f338521b87cd..3eaa85e41eaa 100644
--- a/pkgs/tools/system/proot/default.nix
+++ b/pkgs/tools/system/proot/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "User-space implementation of chroot, mount --bind and binfmt_misc";
     platforms = platforms.linux;
     license = licenses.gpl2;
-    maintainers = with self.stdenv.lib.maintainers; [ ianwookim ];
+    maintainers = [ maintainers.ianwookim ];
   };
 }
 
