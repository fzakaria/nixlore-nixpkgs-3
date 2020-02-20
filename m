From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cvxpy: init at 1.0.25
Date: Thu, 20 Feb 2020 05:14:02 +0000
Message-ID: <78898.rc381762189@nixpkgs.nixlore.dev>
In-Reply-To: <78898.patch.261b30a0f48b@nixpkgs.nixlore.dev>
References: <78898@nixpkgs.nixlore.dev> <78898.patch.261b30a0f48b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78898#discussion_r381762189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1904,6 +1904,8 @@ in {
>  
>    cvxopt = callPackage ../development/python-modules/cvxopt { };
>  
> +  cvxpy = callPackage ../development/python-modules/cvxpy { scs = self.scs; };

unneeded, default behavior of callPackage
```suggestion
  cvxpy = callPackage ../development/python-modules/cvxpy { };
```
