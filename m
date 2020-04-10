From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.sane: init at 2.8.2
Date: Fri, 10 Apr 2020 20:02:16 +0000
Message-ID: <84935.rc406919483@nixpkgs.nixlore.dev>
In-Reply-To: <84935.patch.f92888912142@nixpkgs.nixlore.dev>
References: <84935@nixpkgs.nixlore.dev> <84935.patch.f92888912142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84935#discussion_r406919483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5608,6 +5608,8 @@ in {
>  
>    safe = callPackage ../development/python-modules/safe { };
>  
> +  sane = callPackage ../development/python-modules/sane { };

future proof against a package of the same name being added python-modules
```suggestion
  sane = callPackage ../development/python-modules/sane {
    inherit (pkgs) saneBackends;
  };
```
