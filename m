From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepin: setup hook grep with '-a'
Date: Sun, 07 Apr 2019 16:25:41 +0000
Message-ID: <59122.patch.29a7f77c459f@nixpkgs.nixlore.dev>
In-Reply-To: <59122@nixpkgs.nixlore.dev>
References: <59122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59122/commits/29a7f77c459f7cec3669d46991b4942c46c36c7b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/deepin/setup-hook.sh b/pkgs/desktops/deepin/setup-hook.sh
index 15fe5be1538d..63a43bb58407 100755
--- a/pkgs/desktops/deepin/setup-hook.sh
+++ b/pkgs/desktops/deepin/setup-hook.sh
@@ -11,7 +11,7 @@ searchHardCodedPaths() {
     grep --color=always -r -E '\<(ExecStart|Exec|startDetached|execute|exec\.(Command|LookPath))\>' $dir || true
 
     echo ----------- looking for hard coded paths
-    grep --color=always -r -E '/(usr|bin|sbin|etc|var|opt)\>' $dir || true
+    grep --color=always -a -r -E '/(usr|bin|sbin|etc|var|opt)\>' $dir || true
 
     echo ----------- done
 }
