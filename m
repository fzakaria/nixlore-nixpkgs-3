From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use git tag instead of git revision
Date: Fri, 13 Apr 2018 15:03:48 +0000
Message-ID: <38905.patch.fd591c07a66d@nixpkgs.nixlore.dev>
In-Reply-To: <38905@nixpkgs.nixlore.dev>
References: <38905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38905/commits/fd591c07a66dd3a83a76ec9f6ae9699b971c51cb
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/c14/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
index 09ce712c5d74..242abc2ece79 100644
--- a/pkgs/applications/networking/c14/default.nix
+++ b/pkgs/applications/networking/c14/default.nix
@@ -3,14 +3,13 @@
 buildGoPackage rec {
   name = "c14-cli-${version}";
   version = "0.3";
-  rev = "a9c2cd8";
 
   goPackagePath = "github.com/online-net/c14-cli";
 
   src = fetchFromGitHub {
     owner = "online-net";
     repo = "c14-cli";
-    inherit rev;
+    rev = "${version}";
     sha256 = "0b1piviy6vvdbak8y8bc24rk3c1fi67vv3352pmnzvrhsar2r5yf";
   };
 
