From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Fri, 16 Aug 2019 18:55:19 +0000
Message-ID: <56430.c522115381@nixpkgs.nixlore.dev>
In-Reply-To: <56430@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#issuecomment-522115381
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying this out now.

What do you think about:

```diff
diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
index 8ca07d755f0..a98716536d6 100644
--- a/nixos/modules/services/development/guix.nix
+++ b/nixos/modules/services/development/guix.nix
@@ -31,6 +31,7 @@ in {
   };
 
   config = mkIf (cfg.enable) {
+    environment.systemPackages = [ cfg.package ];
 
     users = {
       extraUsers = lib.fold (a: b: a // b) {} (builtins.map buildGuixUser (lib.range 1 10));
```
