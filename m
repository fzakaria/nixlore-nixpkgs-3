From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/science/robotics/betaflight-configurator/default.nix
Date: Fri, 28 Dec 2018 15:40:54 +0000
Message-ID: <53013.patch.db3a1d8adbd1@nixpkgs.nixlore.dev>
In-Reply-To: <53013@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013/commits/db3a1d8adbd1476b3a04c6c8abe3e1275f8d6541
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Paul TREHIOU <paul@nyanlout.re>
---
 .../science/robotics/betaflight-configurator/default.nix      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/robotics/betaflight-configurator/default.nix b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
index bc907bedb9c0..6220206b1a37 100644
--- a/pkgs/applications/science/robotics/betaflight-configurator/default.nix
+++ b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
     sha256 = "1l4blqgaqfrnydk05q6pwdqdhcly2f8nwzrv0749cqmfiinh8ygc";
   };
 
-  buildInputs = [ unzip ];
+  nativeBuildInputs = [ wrapGAppsHook ];
+  
+  buildInputs = [ unzip gsettings-desktop-schemas gtk3 ];
   
   installPhase = ''
     mkdir -p $out/bin \
