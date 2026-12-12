From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] qt5.qtModule: enable strictDeps
Date: Sat, 12 Dec 2026 15:20:34 +0000
Message-ID: <601400.patch.2483aef408b3@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/2483aef408b36af8c09661f1219ac6c59d46bd59
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152034.K-pUdOGfTutvrwHI_AmGJfFxiFr1Sw1Df4QTC4aRYUQ@z>

---
 pkgs/development/libraries/qt-5/qtModule.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index db3519cdda51..38cf377e6e22 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -30,6 +30,8 @@ mkDerivation (
 
     buildInputs = args.buildInputs or [ ];
 
+    strictDeps = true;
+
     nativeBuildInputs =
       (args.nativeBuildInputs or [ ])
       ++ [
