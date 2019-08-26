From: "Alkeryn" <plbraundev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckb-next: fix #67371
Date: Mon, 26 Aug 2019 12:22:28 +0000
Message-ID: <67495.patch.43ab91e6c405@nixpkgs.nixlore.dev>
In-Reply-To: <67495@nixpkgs.nixlore.dev>
References: <67495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67495/commits/43ab91e6c405fc70b04b3ba3f88711aa6a382c82
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ckb-next/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index b02446cd3e1b..e913d5176839 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -23,6 +23,10 @@ mkDerivation rec {
     cmake
   ];
 
+  cmakeFlags = [
+    "-DINSTALL_DIR_ANIMATIONS=libexec"
+  ];
+
   patches = [
     ./install-dirs.patch
     ./systemd-service.patch
