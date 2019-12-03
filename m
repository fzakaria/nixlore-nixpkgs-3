From: "thmzlt" <thmzlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minikube: 1.2.0 -> 1.6.2
Date: Tue, 03 Dec 2019 11:15:56 +0000
Message-ID: <66578.c561122505@nixpkgs.nixlore.dev>
In-Reply-To: <66578@nixpkgs.nixlore.dev>
References: <66578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66578#issuecomment-561122505
X-GitHub-Login: thmzlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to update 1.2.0 -> 1.5.2 by bumping the minikube version in master (and updating the modSha256):

```patch
diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
index 5637e486ef1..e107cb98212 100644
--- a/pkgs/applications/networking/cluster/minikube/default.nix
+++ b/pkgs/applications/networking/cluster/minikube/default.nix
@@ -13,7 +13,7 @@ let

 in buildGoModule rec {
   pname   = "minikube";
-  version = "1.2.0";
+  version = "1.5.2";

   kubernetesVersion = "1.15.0";

@@ -26,7 +26,7 @@ in buildGoModule rec {
     sha256 = "0l9znrp49877cp1bkwx84c8lv282ga5a946rjbxi8gznkf3kwaw7";
   };

-  modSha256 = "1cp63n0x2lgbqvvymx9byx48r42qw6w224x5x4iiarc2nryfdhn0";
+  modSha256 = "1spyc71jfa05dyf30q30hjk2lx5w7929jsm3p03gbm6ssvmclfrh";

   buildInputs = [ go-bindata makeWrapper gpgme ] ++ stdenv.lib.optional stdenv.hostPlatform.isDarwin vmnet;
   subPackages = [ "cmd/minikube" ] ++ stdenv.lib.optional stdenv.hostPlatform.isDarwin "cmd/drivers/hyperkit";
```
