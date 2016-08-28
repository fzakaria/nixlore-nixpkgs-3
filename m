From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Persistant Postgresql linker error
Date: Sun, 28 Aug 2016 22:26:25 +0000
Message-ID: <17722.c243003413@nixpkgs.nixlore.dev>
In-Reply-To: <17722@nixpkgs.nixlore.dev>
References: <17722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17722#issuecomment-243003413
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got nix-build working by 

```
diff --git a/server/default.nix b/server/default.nix
index 6b8e5a3..a6ff51d 100644
--- a/server/default.nix
+++ b/server/default.nix
@@ -16,7 +16,7 @@ let
         isExecutable = true;
         libraryHaskellDepends = [
           aeson base mtl persistent persistent-postgresql persistent-template
-          servant-server wai warp postgresql openssl
+          servant-server wai warp postgresql.lib openssl
         ];
         executableHaskellDepends = [
           base monad-logger persistent-postgresql warp postgresql openssl
```
