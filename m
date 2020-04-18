From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lektor: make available as application
Date: Sat, 18 Apr 2020 01:33:47 +0000
Message-ID: <85475.patch.2468279e3a19@nixpkgs.nixlore.dev>
In-Reply-To: <85475@nixpkgs.nixlore.dev>
References: <85475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85475/commits/2468279e3a196c8c6cd4a7284ee988a8a2d8f7e5
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because this isn't only a library

resolves NixOS/nixpkgs#55820
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b55ad38a590..de6a538164ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -982,6 +982,8 @@ in
 
   lastpass-cli = callPackage ../tools/security/lastpass-cli { };
 
+  lektor = with python3Packages; toPythonApplication lektor;
+
   lesspass-cli = callPackage ../tools/security/lesspass-cli { };
 
   pacparser = callPackage ../tools/networking/pacparser { };
