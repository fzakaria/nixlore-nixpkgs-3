From: "Anton Rudeshko" <anton@rudeshko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-disk: 0.1.6.1080 -> 0.1.6.1082
Date: Wed, 23 Dec 2026 19:59:53 +0000
Message-ID: <606598.patch.2ec0f50a5a90@nixpkgs.nixlore.dev>
In-Reply-To: <606598@nixpkgs.nixlore.dev>
References: <606598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606598/commits/2ec0f50a5a906d361c01f908470ae9b4d312151e
X-GitHub-Login: anton-rudeshko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ya/yandex-disk/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
index 5323d5d04386..f3bb446228b0 100644
--- a/pkgs/by-name/ya/yandex-disk/package.nix
+++ b/pkgs/by-name/ya/yandex-disk/package.nix
@@ -15,27 +15,22 @@ let
       {
         arch = "x86_64";
         gcclib = "${lib.getLib stdenv.cc.cc}/lib";
-        sha256 = "sha256-HH/pLZmDr6m/B3e6MHafDGnNWR83oR2y1ijVMR/LOF0=";
-        webarchive = "20220519080155";
+        sha256 = "sha256-qNqFVX9ICG5ta3GMlwkRlZRFIcFWaXq6v50E8USuVaw=";
       }
     else
       {
         arch = "i386";
         gcclib = "${lib.getLib stdenv.cc.cc}/lib";
-        sha256 = "sha256-28dmdnJf+qh9r3F0quwlYXB/UqcOzcHzuzFq8vt2bf0=";
-        webarchive = "20220519080430";
+        sha256 = "sha256-6fIim/JIYUVrr/CYlIvP4a52KoI+/56xAHWc4VffTk0=";
       };
 in
 stdenv.mkDerivation rec {
 
   pname = "yandex-disk";
-  version = "0.1.6.1080";
+  version = "0.1.6.1082";
 
   src = fetchurl {
-    urls = [
-      "https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${pname}-${version}-1.fedora.${p.arch}.rpm"
-      "https://web.archive.org/web/${p.webarchive}/https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${pname}-${version}-1.fedora.${p.arch}.rpm"
-    ];
+    url = "https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${pname}-${version}-1.fedora.${p.arch}.rpm";
     sha256 = p.sha256;
   };
 
