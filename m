From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeval: don't include huge schema to save space in hydra
Date: Wed, 18 Mar 2020 01:37:40 +0000
Message-ID: <82816.rc394060899@nixpkgs.nixlore.dev>
In-Reply-To: <82816.patch.9d144b84a339@nixpkgs.nixlore.dev>
References: <82816@nixpkgs.nixlore.dev> <82816.patch.9d144b84a339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82816#discussion_r394060899
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeval/schema.nix b/pkgs/applications/networking/cluster/kubeval/schema.nix
> @@ -0,0 +1,15 @@
> [...]
> +  name = "kubeval-schema";
> +  owner = "instrumenta";
> +  repo = "kubernetes-json-schema";
> +  rev = "6a498a60dc68c5f6a1cc248f94b5cd1e7241d699";
> +  sha256 = "1y9m2ma3n4h7sf2lg788vjw6pkfyi0fa7gzc870faqv326n6x2jr";
> +
> +  # the schema is huge (> 7GB), we don't get any benefit from building int on hydra
> +  meta.hydraPlatforms = [];

This doesn't seem to have an effect:
```
# nix-instantiate --eval nixos/release-combined.nix -A nixpkgs.kubeval-schema
{ x86_64-linux = <CODE>; }
```
