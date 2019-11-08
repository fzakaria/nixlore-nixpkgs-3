From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 08 Nov 2019 21:46:50 +0000
Message-ID: <70389.rc344379651@nixpkgs.nixlore.dev>
In-Reply-To: <70389.patch.bad2662e07bd@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev> <70389.patch.bad2662e07bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r344379651
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5153,6 +5153,13 @@ in {
>  
>    transitions = callPackage ../development/python-modules/transitions { };
>  
> +  essentia = (toPythonModule (pkgs.essentia.override {
> +    pythonPackages = self;

instead of passing the package scope, you should pass the interpreter, then pythonPackages -> python.pkgs
```suggestion
    inherit python;
```
