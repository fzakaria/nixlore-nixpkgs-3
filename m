From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] remove useless code
Date: Thu, 28 Jun 2018 21:19:18 +0000
Message-ID: <42745.patch.e3c1818f4bae@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/e3c1818f4baeb525a3468d6693c24f6916534a78
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/hmetis/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index f6c31c8f5cfc..cc9ecd9d42fc 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -12,8 +12,6 @@ stdenv.mkDerivation rec {
   };
   src = [ hmetissrc ];
 
-  doCheck = true;
-
   installPhase = ''
     mkdir -p $out/bin
     for binaryfile in hmetis khmetis shmetis; do 
