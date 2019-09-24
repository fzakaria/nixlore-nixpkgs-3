From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyrsistent: 0.15.2 -> 0.15.4
Date: Tue, 24 Sep 2019 21:05:34 +0000
Message-ID: <69364.rc327834080@nixpkgs.nixlore.dev>
In-Reply-To: <69364.patch.f82131954480@nixpkgs.nixlore.dev>
References: <69364@nixpkgs.nixlore.dev> <69364.patch.f82131954480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69364#discussion_r327834080
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrsistent/default.nix b/pkgs/development/python-modules/pyrsistent/default.nix
> @@ -9,17 +9,21 @@
> [...]
>    };
> 
>    propagatedBuildInputs = [ six ];
> 
>    checkInputs = [ pytestrunner pytest hypothesis ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.py --replace 'pytest<5' 'pytest<=5.1'

So we don't have to update for pytest5.2
```suggestion
    substituteInPlace setup.py --replace 'pytest<5' 'pytest'
```
