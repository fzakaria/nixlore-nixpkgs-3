From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Sat, 22 Feb 2020 18:21:00 +0000
Message-ID: <80808.rc382931292@nixpkgs.nixlore.dev>
In-Reply-To: <80808.patch.0535bae51d81@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.patch.0535bae51d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r382931292
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -817,10 +819,16 @@ in {
> [...]
>  
> +  launchpadlib = callPackage ../development/python-modules/launchpadlib { };
> +
>    lazr_config = callPackage ../development/python-modules/lazr/config.nix { };
>  
>    lazr_delegates = callPackage ../development/python-modules/lazr/delegates.nix { };
>  
> +  lazr_restfulclient = callPackage ../development/python-modules/lazr/restfulclient.nix { };

```suggestion
  lazr-restfulclient = callPackage ../development/python-modules/lazr-restfulclient/default.nix { };
```
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines for the normalization.

Since each of these correspond to a package on pypi, they should be treated like individual packages. The fact that they share a namespace is just coincidental.
