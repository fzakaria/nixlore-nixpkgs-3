From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] tests: test LibreOffice executables
Date: Mon, 12 Mar 2018 02:06:12 +0000
Message-ID: <36842.patch.367a5a41a99d@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/367a5a41a99dc3667f4db0431c04b2a30b14d91b
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/default.nix b/tests/default.nix
index df25c17324bb..c095568339e8 100644
--- a/tests/default.nix
+++ b/tests/default.nix
@@ -6,6 +6,7 @@ rec {
 
   maxima = callTest ./maxima.nix {};
   libreoffice = callTest ./libreoffice.nix {};
+  libreoffice-executables = test-lib.checkAllExecutables pkgs.libreoffice {};
 
   coreutils = callTest ./coreutils.nix {};
   coreutils-versions = coreutils.versions;
