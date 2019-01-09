From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 09 Jan 2019 07:25:38 +0000
Message-ID: <42838.rc246279843@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc245578651@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc245578651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r246279843
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -12,25 +12,19 @@
> [...]
>  with stdenv.lib;
>  
> -with import ../../../../lib/kernel.nix { inherit (stdenv) lib; inherit version; };
> +  with import ../../../../lib/kernel.nix { inherit (stdenv) lib; };
>  
>  let
> +  # Common patterns/legacy
> +  when = cond: opt: if cond then opt else null;

good idea
