From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 24 Jul 2019 07:59:45 +0000
Message-ID: <64989.rc306675528@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r306675528
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1302,6 +1302,8 @@ in
>  
>    clprover = callPackage ../applications/science/logic/clprover/clprover.nix { };
>  
> +  coloredlogs = python3Packages.callPackage ../development/python-modules/coloredlogs {};

```suggestion
  coloredlogs = with python3Packages; toPythonApplication coloredlogs;
```

This is how the manual suggest how to do this.
