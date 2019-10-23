From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Papis bump
Date: Wed, 23 Oct 2019 04:52:01 +0000
Message-ID: <71756.rc337848598@nixpkgs.nixlore.dev>
In-Reply-To: <71756.patch.6392a0eb838b@nixpkgs.nixlore.dev>
References: <71756@nixpkgs.nixlore.dev> <71756.patch.6392a0eb838b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71756#discussion_r337848598
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2635,7 +2635,7 @@ in {
>  
>    paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
>  
> -  papis = callPackage ../development/python-modules/papis { };
> +  papis = disabledIf (!isPy3k) (callPackage ../development/python-modules/papis { });

please move this into the expression
```suggestion
  papis =callPackage ../development/python-modules/papis { };
```
