From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-persistenced: use the platform's ELF interpreter for origBin
Date: Sat, 19 Dec 2026 13:20:13 +0000
Message-ID: <604654.patch.fd846c699196@nixpkgs.nixlore.dev>
In-Reply-To: <604654@nixpkgs.nixlore.dev>
References: <604654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604654/commits/fd846c6991968b691fc6c079f085dc094c7f4d32
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The copy saved in $out/origBin for mounting in containers had its ELF
interpreter pinned to /lib64/ld-linux-x86-64.so.2, which cannot run on
aarch64-linux. Use /lib/ld-linux-aarch64.so.1 there instead, and throw an
error for other platforms.

Assisted-by: Antigravity: Gemini Helium
---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 556e53f937af..00fd62efc38f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -52,7 +52,14 @@ stdenv.mkDerivation {
     # Save a copy of persistenced for mounting in containers
     mkdir $out/origBin
     cp $out/{bin,origBin}/nvidia-persistenced
-    patchelf --set-interpreter /lib64/ld-linux-x86-64.so.2 $out/origBin/nvidia-persistenced
+    patchelf --set-interpreter ${
+      if stdenv.hostPlatform.isx86_64 then
+        "/lib64/ld-linux-x86-64.so.2"
+      else if stdenv.hostPlatform.isAarch64 then
+        "/lib/ld-linux-aarch64.so.1"
+      else
+        throw "nvidia-persistenced: unknown ELF interpreter path for ${stdenv.hostPlatform.system}"
+    } $out/origBin/nvidia-persistenced
 
     addDriverRunpath $out/bin/nvidia-persistenced
   '';
