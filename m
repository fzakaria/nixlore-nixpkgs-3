From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: fix build on darwin
Date: Sat, 02 Jan 2027 08:50:19 +0000
Message-ID: <610490.patch.eb4c777e1d73@nixpkgs.nixlore.dev>
In-Reply-To: <610490@nixpkgs.nixlore.dev>
References: <610490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610490/commits/eb4c777e1d73f10834353dfa6cf229f7c758397d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index e729c9940496..6c58a38386a0 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -83,7 +83,7 @@ let
         ++ (overrides.cmakeFlags or [ ]);
 
         preConfigure = ''
-          patchShebangs scripts
+          patchShebangs scripts macx/scripts/osxdist.py
         '';
 
         passthru.tests.connectivity = nixosTests.mumble;
