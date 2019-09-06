From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop unsupported go version 1.11
Date: Fri, 06 Sep 2019 10:19:38 +0000
Message-ID: <68195.rc321671318@nixpkgs.nixlore.dev>
In-Reply-To: <68195.rc321670600@nixpkgs.nixlore.dev>
References: <68195@nixpkgs.nixlore.dev> <68195.rc321670600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68195#discussion_r321671318
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2011,11 +2011,7 @@ in
> [...]
>    mongodb-compass = callPackage ../tools/misc/mongodb-compass { };
>  
> -  mongodb-tools = callPackage ../tools/misc/mongodb-tools {
> -    # XXX: this is failing with Go 1.12. Error is related to cgo, an
> -    # update to this package might fix it.
> -    buildGoPackage = buildGo111Package;
> -  };
> +  mongodb-tools = callPackage ../tools/misc/mongodb-tools { };

Ok you mentioned that in your PR description already.
