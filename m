From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linphone: 3.8.5 -> 3.9.1
Date: Mon, 05 Sep 2016 23:07:23 +0000
Message-ID: <18334.patch.53c400355947@nixpkgs.nixlore.dev>
In-Reply-To: <18334@nixpkgs.nixlore.dev>
References: <18334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18334/commits/53c400355947f4b93c201e30473a652250544e2c
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.10.2 is available from github but there is no autoconfigured tarball
and they added a dependency that's not packaged for nix (bctoolbox)
---
 .../networking/instant-messengers/linphone/default.nix    | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
index 781d10cbc4f9..2df428a1eb46 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/default.nix
@@ -5,11 +5,13 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "linphone-3.8.5";
+  name = "linphone-${version}";
+  major = "3.9";
+  version = "${major}.1";
 
   src = fetchurl {
-    url = "mirror://savannah/linphone/3.8.x/sources/${name}.tar.gz";
-    sha256 = "10brlbwkk61nhd5v2sim1vfv11xm138l1cqqh3imhs2sigmzzlax";
+    url = "mirror://savannah/linphone/${major}.x/sources/${name}.tar.gz";
+    sha256 = "1b14gwq36d0sbn1125if9zydll9kliigk19zchbqiy9n2gjymrl4";
   };
 
   buildInputs = [
