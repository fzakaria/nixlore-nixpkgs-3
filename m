From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b4: init at 0.4.0
Date: Sun, 03 May 2020 18:58:59 +0000
Message-ID: <86558.rc419144638@nixpkgs.nixlore.dev>
In-Reply-To: <86558.patch.9ed32f0facd6@nixpkgs.nixlore.dev>
References: <86558@nixpkgs.nixlore.dev> <86558.patch.9ed32f0facd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86558#discussion_r419144638
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -490,6 +490,8 @@ in {
>  
>    azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
>  
> +  b4 = callPackage ../applications/version-management/git-and-tools/b4 { };

python-modules shouldn't contain a `buildPythonApplication`. The package won't appear to downstream dependencies.

If you want to package this a python module, please use buildPythonPackage or `pythonXPackages.toPythonModule`
