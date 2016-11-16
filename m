From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.3.1 -> 1.5.0
Date: Wed, 16 Nov 2016 16:29:44 +0000
Message-ID: <20459.rc88273038@nixpkgs.nixlore.dev>
In-Reply-To: <20459.rc88241263@nixpkgs.nixlore.dev>
References: <20459@nixpkgs.nixlore.dev> <20459.rc88241263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20459#discussion_r88273038
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
> @@ -2,15 +2,24 @@
> [...]
> +  version = "1.5.0";
> +  rev = "66f10023539b5e0e27485a34048366ca1133872f";
>    goPackagePath = "github.com/digitalocean/doctl";
>  
> +  excludedPackages = "cmd/doctl-gen-doc cmd/install-doctl cmd/release-doctl";
> +  buildFlagsArray = let t = "${goPackagePath}"; in ''
> +     -ldflags=
> +        -X ${t}.Major=1

you could make variables named `major`, `minor` and `patch` and use those to build `version` and `ldflags`
