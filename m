From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fixup! libreoffice-online: init at 7.0.1.1
Date: Thu, 09 Jan 2020 18:02:11 +0000
Message-ID: <77383.patch.313bcafd0082@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383/commits/313bcafd00825a4e11da5c292ad7b6b0d7a5f556
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/office/libreoffice/online/loleaflet-deps.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/online/loleaflet-deps.nix b/pkgs/applications/office/libreoffice/online/loleaflet-deps.nix
index 89b805fc1538..eca2b4a79ef5 100644
--- a/pkgs/applications/office/libreoffice/online/loleaflet-deps.nix
+++ b/pkgs/applications/office/libreoffice/online/loleaflet-deps.nix
@@ -6,8 +6,8 @@
 
 let
   nodeEnv = import ../../../../development/node-packages/node-env.nix {
-    inherit (pkgs) stdenv python2 util-linux runCommand writeTextFile;
-    inherit nodejs;
+    inherit (pkgs) stdenv lib python2 runCommand writeTextFile;
+    inherit pkgs nodejs;
     libtool = if pkgs.stdenv.isDarwin then pkgs.darwin.cctools else null;
   };
 in
