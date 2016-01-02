From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ati-drivers : Fix some paths in ati_unfree This hopefully closes https://github.com/NixOS/nixpkgs/issues/11740 The commit removes two empty paths to libX11.so.6 in two files where it was duplicated and adds the path to libstdc++ in some others. Each file was checked using ldd https://github.com/NixOS/nixpkgs/pull/11817 can be rejected if this commit is taken instead.
Date: Sat, 02 Jan 2016 13:56:47 +0000
Message-ID: <12089.patch.d19ffe2f29f2@nixpkgs.nixlore.dev>
In-Reply-To: <12089@nixpkgs.nixlore.dev>
References: <12089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12089/commits/d19ffe2f29f2b61d31fba12a4e4fb5156fda6106
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ati-drivers/builder.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/ati-drivers/builder.sh b/pkgs/os-specific/linux/ati-drivers/builder.sh
index 520f20e2ed6e..5ee5d1b913d0 100644
--- a/pkgs/os-specific/linux/ati-drivers/builder.sh
+++ b/pkgs/os-specific/linux/ati-drivers/builder.sh
@@ -226,8 +226,12 @@ fi
   fi
 
   # libstdc++ and gcc are needed by some libs
+  patchelf --remove-needed libX11.so.6 $out/lib/dri/fglrx_dri.so
+  patchelf --remove-needed libX11.so.6 $out/lib/fglrx_dri.so
   patchelf --set-rpath $gcc/$lib_arch $out/lib/libatiadlxx.so
   patchelf --set-rpath $gcc/$lib_arch $out/lib/xorg/modules/glesx.so
+  patchelf --set-rpath $gcc/$lib_arch/ $out/lib/dri/fglrx_dri.so
+  patchelf --set-rpath $gcc/$lib_arch/ $out/lib/libaticaldd.so
 }
 
 if test -z "$libsOnly"; then
