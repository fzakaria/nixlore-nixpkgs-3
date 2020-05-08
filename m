From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Fri, 08 May 2020 11:42:11 +0000
Message-ID: <86927.rc422096699@nixpkgs.nixlore.dev>
In-Reply-To: <86927.rc420569489@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.rc420569489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r422096699
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # ensures only the cli binary is built and we don't clutter bin/ with submodules
> +  subPackages = [ "." ];
> +
> +  # we need to rename the resulting binary but can't use buildFlags with -o here
> +  # because these are passed to "go install" which does not recognize -o
> +  postBuild = ''
> +    mv go/bin/cli go/bin/exo

Yea, the `buildGoPackage` and `buildGoModule` functions are buggy and they are going through some refactoring these days. The comment is pretty good right now so :+1:.
