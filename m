From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metrics build failure (due to closures.lapp) blocks nixpkgs-unstable
Date: Fri, 01 May 2020 08:01:26 +0000
Message-ID: <86439.c622291353@nixpkgs.nixlore.dev>
In-Reply-To: <86439@nixpkgs.nixlore.dev>
References: <86439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86439#issuecomment-622291353
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it weird how that would have worked before, but it was a long time ago I used apache and I've never used it on NixOS.

But with this change it seems to build:
```diff
diff --git a/nixos/release.nix b/nixos/release.nix
index d31fbd11e5c..cf16986b213 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -314,9 +314,9 @@ in rec {
     lapp = makeClosure ({ pkgs, ... }:
       { services.httpd.enable = true;
         services.httpd.adminAddr = "foo@example.org";
+        services.httpd.enablePHP = true;
         services.postgresql.enable = true;
         services.postgresql.package = pkgs.postgresql;
-        environment.systemPackages = [ pkgs.php ];
       });
   };
 }
```
