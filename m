From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: 0.11.25 -> 0.12.2
Date: Tue, 10 Nov 2015 23:09:37 +0000
Message-ID: <10952.patch.707db01a8681@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952/commits/707db01a868156aafca9e7a235782365de7dba96
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 2 +-
 pkgs/top-level/go-packages.nix                  | 7 +++----
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 4eb32b1cf306..4c0b246475f2 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -21,7 +21,7 @@ in
         description = ''
           Whether to enable the Syncthing, self-hosted open-source alternative
           to Dropbox and BittorrentSync. Initial interface will be
-          available on http://127.0.0.1:8080/.
+          available on http://127.0.0.1:8384/.
         '';
       };
 
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 700a07cb73bb..fdd18fdefc58 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -585,7 +585,7 @@ let
     repo = "pretty-words";
     sha256 = "1466wjhrg9lhqmzil1vf8qj16fxk32b5kxlcccyw2x6dybqa6pkl";
   };
-  
+
   meddler = buildFromGitHub {
     rev = "d2b51d2b40e786ab5f810d85e65b96404cf33570";
     owner = "odeke-em";
@@ -2910,12 +2910,11 @@ let
   };
 
   syncthing = buildFromGitHub rec {
-    version = "0.11.25";
+    version = "0.12.2";
     rev = "v${version}";
     owner = "syncthing";
     repo = "syncthing";
-    sha256 = "17phkj0dxzc1j755ddpf15rq34yp52pw2lx9kpg7gyc9qp0pzacl";
-    doCheck = false; # Tests are currently broken for 32-bit but they are benign
+    sha256 = "0jav0ccmin7xk61qj2lqa0jdpl6xsqsrfrm8inpc1y8r0j8pn01g";
     buildInputs = [
       go-lz4 du luhn xdr snappy ratelimit osext syncthing-protocol relaysrv
       goleveldb suture qart crypto net text
