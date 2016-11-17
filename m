From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.3.1 -> 1.5.0
Date: Thu, 17 Nov 2016 09:34:08 +0000
Message-ID: <20459.rc88415380@nixpkgs.nixlore.dev>
In-Reply-To: <20459.patch.561518e9ff43@nixpkgs.nixlore.dev>
References: <20459@nixpkgs.nixlore.dev> <20459.patch.561518e9ff43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20459#discussion_r88415380
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
> @@ -2,15 +2,27 @@
> [...]
> +  version = "${major}.${minor}.${patch}";
> +  major = 1;
> +  minor = 5;
> +  patch = 0;
> +  rev = "66f10023539b5e0e27485a34048366ca1133872f";
>    goPackagePath = "github.com/digitalocean/doctl";
>  
> +  excludedPackages = "cmd/doctl-gen-doc cmd/install-doctl cmd/release-doctl";

Hum, this might need to be the complete package (i.e. `github.com/digitalocean/doctl/cmd/…`) because it's still generating these binaries that are not needed… I'll look into it.
