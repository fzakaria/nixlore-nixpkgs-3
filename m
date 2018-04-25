From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] limesuite: removed unnecessary cmakeFlag
Date: Wed, 25 Apr 2018 19:42:13 +0000
Message-ID: <39504.patch.42297b0e1ce0@nixpkgs.nixlore.dev>
In-Reply-To: <39504@nixpkgs.nixlore.dev>
References: <39504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39504/commits/42297b0e1ce0198fa87b3b1d31c2057707ad4611
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/limesuite/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/limesuite/default.nix b/pkgs/applications/misc/limesuite/default.nix
index fb1ef8fb6696..4599fab0c6d6 100644
--- a/pkgs/applications/misc/limesuite/default.nix
+++ b/pkgs/applications/misc/limesuite/default.nix
@@ -30,8 +30,6 @@ in stdenv.mkDerivation {
     libX11
   ];
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
-
   postInstall = ''
     mkdir -p $out/lib/udev/rules.d
     cp ../udev-rules/64-limesuite.rules $out/lib/udev/rules.d
