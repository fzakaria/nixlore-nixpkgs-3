From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: use bundled version of poppler
Date: Wed, 04 Dec 2019 00:17:29 +0000
Message-ID: <74952.patch.7e4005e61d0e@nixpkgs.nixlore.dev>
In-Reply-To: <74952@nixpkgs.nixlore.dev>
References: <74952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74952/commits/7e4005e61d0ea52e92a195c2cf88ec4673fd0368
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 2 ++
 pkgs/applications/office/libreoffice/still.nix   | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 912ab42ce28a..ec147447b442 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -349,6 +349,8 @@ in stdenv.mkDerivation rec {
     # https://github.com/NixOS/nixpkgs/commit/5c5362427a3fa9aefccfca9e531492a8735d4e6f
     "--without-system-orcus"
     "--without-system-xmlsec"
+    # workaround https://github.com/NixOS/nixpkgs/issues/74948
+    "--without-system-poppler"
   ];
 
   checkPhase = ''
diff --git a/pkgs/applications/office/libreoffice/still.nix b/pkgs/applications/office/libreoffice/still.nix
index ee1497bfb7e9..b9a87af121a3 100644
--- a/pkgs/applications/office/libreoffice/still.nix
+++ b/pkgs/applications/office/libreoffice/still.nix
@@ -346,6 +346,8 @@ in stdenv.mkDerivation rec {
     # https://github.com/NixOS/nixpkgs/commit/5c5362427a3fa9aefccfca9e531492a8735d4e6f
     "--without-system-orcus"
     "--without-system-xmlsec"
+    # workaround https://github.com/NixOS/nixpkgs/issues/74948
+    "--without-system-poppler"
   ];
 
   checkPhase = ''
