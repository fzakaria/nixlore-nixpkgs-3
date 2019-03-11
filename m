From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/tools/misc/findnewest/default.nix
Date: Mon, 11 Mar 2019 19:39:58 +0000
Message-ID: <57435.patch.ce856648f561@nixpkgs.nixlore.dev>
In-Reply-To: <57435@nixpkgs.nixlore.dev>
References: <57435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57435/commits/ce856648f5619aa1f90a2f1b588327ae448c10f2
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: bhipple <bhipple@protonmail.com>
---
 pkgs/development/tools/misc/findnewest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/findnewest/default.nix b/pkgs/development/tools/misc/findnewest/default.nix
index 82504e7ff642..6dd7e90f8f77 100644
--- a/pkgs/development/tools/misc/findnewest/default.nix
+++ b/pkgs/development/tools/misc/findnewest/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "0-wiz-0";
     repo = pname;
-    rev = name;
+    rev = "${pname}-${version}";
     sha256 = "1x1cbn2b27h5r0ah5xc06fkalfdci2ngrgd4wibxjw0h88h0nvgq";
   };
 
