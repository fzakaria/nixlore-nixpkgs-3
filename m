From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: init at 0.0.15
Date: Fri, 27 Sep 2019 00:52:27 +0000
Message-ID: <69433.rc328879230@nixpkgs.nixlore.dev>
In-Reply-To: <69433.patch.7a5edf07bddb@nixpkgs.nixlore.dev>
References: <69433@nixpkgs.nixlore.dev> <69433.patch.7a5edf07bddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69433#discussion_r328879230
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6020,6 +6020,8 @@ in {
>  
>    yarl = callPackage ../development/python-modules/yarl { };
>  
> +  solo-python = disabledIf (! pythonAtLeast "3.6") (callPackage ../development/python-modules/solo-python { });

please move disable logic into expression
```suggestion
  solo-python = callPackage ../development/python-modules/solo-python { };
```
