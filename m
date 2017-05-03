From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 13:30:17 +0000
Message-ID: <25426.rc114543871@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114458003@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114458003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114543871
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -0,0 +1,240 @@
> +{ cfg }: {

If they're fully generated and this is in a module, it might make sense to just import them as straight JSON, possibly even referring to the external file? I don't think import-from-derivation is that big of a deal in system configurations.
