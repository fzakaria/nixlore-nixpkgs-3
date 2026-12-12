From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] qt5.qttools: set LLVM_INSTALL_DIR
Date: Sat, 12 Dec 2026 15:20:31 +0000
Message-ID: <601400.patch.f225a6247922@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/f225a6247922b3239953d7ee652e4bf648eeefbc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152031.N-HnN5itQ3CSt7AcwOGAnYWQiZMguV7UWlVhWOCV43g@z>

---
 pkgs/development/libraries/qt-5/modules/qttools.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
index 438300124964..a36d5d421d3c 100644
--- a/pkgs/development/libraries/qt-5/modules/qttools.nix
+++ b/pkgs/development/libraries/qt-5/modules/qttools.nix
@@ -60,6 +60,9 @@ qtModule {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "bin/macdeployqt" ];
 
+  # Location of llvm-config for qdoc, otherwise looked up in PATH
+  env.LLVM_INSTALL_DIR = "${lib.getDev llvmPackages.libllvm}";
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString (
     stdenv.hostPlatform.isDarwin && qtdeclarative != null
   ) ''-DNIXPKGS_QMLIMPORTSCANNER="${qtdeclarative.dev}/bin/qmlimportscanner"'';
