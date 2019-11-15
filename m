From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.archinfo: init at 8.19.10.30
Date: Fri, 15 Nov 2019 17:26:48 +0000
Message-ID: <73464.rc346930958@nixpkgs.nixlore.dev>
In-Reply-To: <73464.patch.a93a842e6fd6@nixpkgs.nixlore.dev>
References: <73464@nixpkgs.nixlore.dev> <73464.patch.a93a842e6fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73464#discussion_r346930958
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -181,6 +181,8 @@ in {
>  
>    argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
>  
> +  archinfo = disabledIf (!isPy3k) (callPackage ../development/python-modules/archinfo { });

please move disable logic into expression
```suggestion
  archinfo = disabledIf (!isPy3k) (callPackage ../development/python-modules/archinfo { });
```
