From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-node-package.nix takes excessive amount of time
Date: Mon, 29 Aug 2016 19:57:02 +0000
Message-ID: <18090.c243236573@nixpkgs.nixlore.dev>
In-Reply-To: <18090@nixpkgs.nixlore.dev>
References: <18090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18090#issuecomment-243236573
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just by disabling node-packages.nix:

```
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix
index d8eb668..3d9cf8d 100644
--- a/pkgs/top-level/node-packages.nix
+++ b/pkgs/top-level/node-packages.nix
@@ -15,7 +15,7 @@
 , ...
 } @ args:

-with stdenv.lib;
+with stdenv.lib; assert false;

 let
   removeDeps = remove: deps: filterAttrs (n: d: all (r: r != d.pkgName) remove) deps;
```
