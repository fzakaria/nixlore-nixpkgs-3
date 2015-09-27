From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 27 Sep 2015 20:46:37 +0000
Message-ID: <10100.c143594101@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-143594101
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, same error with

```
diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index 034dcb0..4c2a852 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -11,7 +11,7 @@ import ./make-test.nix ({ pkgs, ...} : {
       { config, pkgs, ... }:
         {
           virtualisation.docker.enable = true;
-          virtualisation.docker.storageDriver = "overlay";
+          virtualisation.docker.storageDriver = "devicemapper";
         };
     };
```
