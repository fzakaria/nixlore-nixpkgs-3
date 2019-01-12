From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn package pins nodes 8 and ignores node 10 installed via default.nix
Date: Sat, 12 Jan 2019 00:46:49 +0000
Message-ID: <53820.c453702804@nixpkgs.nixlore.dev>
In-Reply-To: <53820@nixpkgs.nixlore.dev>
References: <53820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53820#issuecomment-453702804
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to override the nodejs version used by yarn https://nixos.org/nixos/nix-pills/nixpkgs-overriding-packages.html
```diff
--- i/shell.nix
+++ w/shell.nix
@@ -3,7 +3,7 @@ stdenv.mkDerivation rec {
   name = "env";
   env = buildEnv { name = name; paths = buildInputs; };
   buildInputs = [
-    yarn
+    (yarn.override { nodejs = nodejs-10_x; })
     nodejs-10_x
   ];
 }
```
