From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Wed, 06 May 2020 06:47:07 +0000
Message-ID: <86927.rc420576316@nixpkgs.nixlore.dev>
In-Reply-To: <86927.rc420569489@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.rc420569489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r420576316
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

Ohh never mind, I understand it all now. It may sound like a stupid request, but would it work if you'd use:

```
postInstall = ''
mv $out/bin/cli $out/bin/exo
'';
```

It's just much more intuitive and readable IMO.
