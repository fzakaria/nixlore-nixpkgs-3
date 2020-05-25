From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: init at 0.0.11
Date: Mon, 25 May 2020 11:41:17 +0000
Message-ID: <85898.c633530622@nixpkgs.nixlore.dev>
In-Reply-To: <85898@nixpkgs.nixlore.dev>
References: <85898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85898#issuecomment-633530622
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works:

```
diff --git i/pkgs/applications/misc/remarkable/rmapi/default.nix w/pkgs/applications/misc/remarkable/rmapi/default.nix
index 66be455a040..0fe0e03060a 100644
--- i/pkgs/applications/misc/remarkable/rmapi/default.nix
+++ w/pkgs/applications/misc/remarkable/rmapi/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
     sha256 = "0zks1pcj2s2pqkmw0hhm41vgdhfgj2r6dmvpsagbmf64578ww349";
   };
 
-  modSha256 = "0w2qiafs5gkgv00yz16bx8yis6gnpxbgqliwrhj5k6z8yy9s7b17";
+  vendorSha256 = "077s13pcql5w2m6wzls1q06r7p501kazbwzxgfh6akwza15kb4is";
 
   meta = with stdenv.lib; {
     description = "A Go app that allows access to the ReMarkable Cloud API programmatically";
```
