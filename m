From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Mon, 07 Jan 2019 08:35:04 +0000
Message-ID: <42838.rc245578651@nixpkgs.nixlore.dev>
In-Reply-To: <42838.patch.7aacbdb8986f@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.patch.7aacbdb8986f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r245578651
X-GitHub-Login: danbst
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

why isn't this `mkIf` too?
