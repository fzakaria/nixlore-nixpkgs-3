From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added myself as a maintainer
Date: Sun, 03 Sep 2017 02:52:16 +0000
Message-ID: <28916.patch.ab2881a4754e@nixpkgs.nixlore.dev>
In-Reply-To: <28916@nixpkgs.nixlore.dev>
References: <28916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28916/commits/ab2881a4754e29edfbc1ea1e907b6ad216f70b74
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                       | 1 +
 pkgs/development/python-modules/secretstorage/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ea1cff03fe2e..e2ee441d9ddf 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -577,6 +577,7 @@
   tavyc = "Octavian Cerna <octavian.cerna@gmail.com>";
   ltavard = "Laure Tavard <laure.tavard@univ-grenoble-alpes.fr>";
   teh = "Tom Hunger <tehunger@gmail.com>";
+  teto = "Matthieu Coudron <mcoudron@hotmail.com>";
   telotortium = "Robert Irelan <rirelan@gmail.com>";
   thall = "Niclas Thall <niclas.thall@gmail.com>";
   thammers = "Tobias Hammerschmidt <jawr@gmx.de>";
diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
index a4ac688c0435..e37e87f7d88e 100644
--- a/pkgs/development/python-modules/secretstorage/default.nix
+++ b/pkgs/development/python-modules/secretstorage/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
     sha256 = "1sjd2jjbxgkkxyrfwx89x0hsnn39w2cr2qkxbg1iz52znr4sqism";
   };
 
-  postPatch = "patchShebangs .";
   propagatedBuildInputs = [ dbus-python cryptography ];
 
   doCheck = false; # requires dbus session
@@ -23,5 +22,6 @@ buildPythonPackage rec {
     description = "Python bindings to FreeDesktop.org Secret Service API";
     license = licenses.bsdOriginal;
     platforms = platforms.linux;
+    maintainer = with maintainers; [ teto ];
   };
 }
