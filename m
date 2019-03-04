From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gcovr: Add alias to pythonPackages.gcovr
Date: Mon, 04 Mar 2019 21:44:27 +0000
Message-ID: <56851.patch.f10b0c6f8ca8@nixpkgs.nixlore.dev>
In-Reply-To: <56851@nixpkgs.nixlore.dev>
References: <56851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56851/commits/f10b0c6f8ca8e57a28e76ee86ec0252c7202f66d
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since gcovr is most likely to be used as a script instead of a library,
we provide an alias to python3Packages.gcovr. We still keep
python2/3Packages.gcovr in case somebody really wants to import it as a
library, which can not entirely be ruled out.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bb2810c65e0..bed8c72c20a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10383,6 +10383,8 @@ in
 
   gcab = callPackage ../development/libraries/gcab { };
 
+  gcovr = with python3Packages; toPythonApplication gcovr;
+
   gcr = callPackage ../development/libraries/gcr { };
 
   gdl = callPackage ../development/libraries/gdl { };
