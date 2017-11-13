From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spl: Broken with 4.14 kernels
Date: Mon, 13 Nov 2017 17:41:10 +0000
Message-ID: <31615.patch.8e2bd255e1aa@nixpkgs.nixlore.dev>
In-Reply-To: <31615@nixpkgs.nixlore.dev>
References: <31615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31615/commits/8e2bd255e1aa9e64751f2cec0f6e089a5e150fd0
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/spl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index 277fde5cc713..c29328687ac7 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -52,6 +52,8 @@ let
           kernel.
         '';
 
+        broken = stdenv.lib.versionAtLeast kernel.version "4.14";
+
         homepage = http://zfsonlinux.org/;
         platforms = platforms.linux;
         license = licenses.gpl2Plus;
