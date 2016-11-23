From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] virtualbox: remove unused code after bad merge
Date: Wed, 23 Nov 2016 17:17:45 +0000
Message-ID: <20659.patch.f581cd7dd1cd@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/f581cd7dd1cdde088667ead9a846b8046267cf1d
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virtualbox/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 58dc482ce1d3..baf18c3f66f4 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -35,11 +35,6 @@ let
     '';
   };
 
-  vbox-qt5-env = buildEnv {
-    name = "vbox-qt5-env-${version}";
-    paths = [ qt5.qtbase.dev qt5.qtbase.out qt5.qtx11extras.dev qt5.qtx11extras.out qt5.qttools.dev ];
-  };
-
 in stdenv.mkDerivation {
   name = "virtualbox-${version}";
 
