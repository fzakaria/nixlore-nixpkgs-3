From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 04:58:26 +0000
Message-ID: <44276.rc206755244@nixpkgs.nixlore.dev>
In-Reply-To: <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r206755244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29,7 +29,14 @@ let
> [...]
>  
> -  callPackage = pkgs.newScope self;
> +  callPackage = pkgs.newScope (self // sharedVersions);
> +
> +  # Some Python packages are released together and share the same version.
> +  # These versions are collected in the sharedVersions attribute set and are
> +  # added to the callPackage scope so that packages can refer to these versions.
> +  sharedVersions = {

I like the idea, but as there currently is only one version I don't think we should have this. If we were to have this, I think this should go to top-level so we could also use it with say `mercurial` and `tortoisehg` and other cases there.
