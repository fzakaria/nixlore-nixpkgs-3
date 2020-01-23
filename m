From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenchant: Fix for darwin/macOS
Date: Thu, 23 Jan 2020 01:28:54 +0000
Message-ID: <78341.rc369893351@nixpkgs.nixlore.dev>
In-Reply-To: <78341.patch.2bf75af84a3c@nixpkgs.nixlore.dev>
References: <78341@nixpkgs.nixlore.dev> <78341.patch.2bf75af84a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78341#discussion_r369893351
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyenchant/default.nix b/pkgs/development/python-modules/pyenchant/default.nix
> @@ -13,25 +13,26 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [ pkgs.enchant1 ];
> -
> -  patchPhase = let
> -    path_hack_script = "s|LoadLibrary(e_path)|LoadLibrary('${pkgs.enchant1}/lib/' + e_path)|";
> -  in ''
> -    sed -i "${path_hack_script}" enchant/_enchant.py
> +  propagatedBuildInputs = [ pkgs.enchant2 ];

pkgs shouldn't be passed directly, please do 
```suggestion
  propagatedBuildInputs = [ enchant2 ];
```

and change the calling location in python-packages.nix to:
```
  pyenchant = callPackage ... {
    enchant2 = pkgs.enchant2;
  };
```
