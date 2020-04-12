From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shellcheck: don't build locally
Date: Sun, 12 Apr 2020 00:44:00 +0000
Message-ID: <85041.c612544480@nixpkgs.nixlore.dev>
In-Reply-To: <85041@nixpkgs.nixlore.dev>
References: <85041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85041#issuecomment-612544480
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. 
Would you mind adding the following?
```diff
--- i/pkgs/development/tools/shellcheck/default.nix
+++ w/pkgs/development/tools/shellcheck/default.nix
@@ -16,13 +16,12 @@ let
     in drv' // { meta = meta' // overrideFn meta'; };
 
   bin = haskell.lib.justStaticExecutables haskellPackages.ShellCheck;
-  src = haskellPackages.ShellCheck.src;
 
   shellcheck = stdenv.mkDerivation {
     pname = "shellcheck";
     version = bin.version;
 
-    inherit src;
+    inherit (haskellPackages.ShellCheck) meta src;
 
     nativeBuildInputs = [ pandoc ];
```
