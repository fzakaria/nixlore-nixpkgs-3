From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addOpenGLRunpath: only apply to ELF files
Date: Thu, 23 May 2019 20:55:16 +0000
Message-ID: <61973.patch.44b551c0c055@nixpkgs.nixlore.dev>
In-Reply-To: <61973@nixpkgs.nixlore.dev>
References: <61973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61973/commits/44b551c0c0555fb6814fdac202d417df98451fe2
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes libglvnd build
---
 pkgs/build-support/add-opengl-runpath/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/add-opengl-runpath/setup-hook.sh b/pkgs/build-support/add-opengl-runpath/setup-hook.sh
index 7645033ca206..e556e7ead2a7 100644
--- a/pkgs/build-support/add-opengl-runpath/setup-hook.sh
+++ b/pkgs/build-support/add-opengl-runpath/setup-hook.sh
@@ -21,6 +21,7 @@ addOpenGLRunpath() {
     done
 
     for file in "$@"; do
+        if ! isELF "$file"; then continue; fi
         local origRpath="$(patchelf --print-rpath "$file")"
         patchelf --set-rpath "@driverLink@/lib:$origRpath" ${forceRpath:+--force-rpath} "$file"
     done
