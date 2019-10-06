From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sourcehut.*: 2019.10.02
Date: Sun, 06 Oct 2019 04:39:37 +0000
Message-ID: <70255.rc331770815@nixpkgs.nixlore.dev>
In-Reply-To: <70255.rc330660124@nixpkgs.nixlore.dev>
References: <70255@nixpkgs.nixlore.dev> <70255.rc330660124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70255#discussion_r331770815
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
> @@ -30,9 +31,34 @@ buildPythonPackage rec {
> [...]
>    doCheck = false;
>  
> +  checkInputs = [
> +    pytest
> +    factory_boy
> +  ];
> +
> +  checkPhase = let

@eadwu Let's get straight to the issue. The `checkPhase` definition that you introduce here has no effect, it's a dead code as far as I can tell. For example, if I do a simple modification:
```diff
diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
index b4928a7de5c..f172e8da33a 100644
--- a/pkgs/applications/version-management/sourcehut/todo.nix
+++ b/pkgs/applications/version-management/sourcehut/todo.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
       origin=http://meta.sr.ht.local
     '';
   in ''
+false
     cp -f ${config} config.ini
     pytest tests/
   '';

```
the build will still succeed. I believe you either need to use `installCheckPhase` and then remove `doCheck = false` or just not commit this chunk of dead code.
