From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Mon, 18 Jun 2018 09:26:23 +0000
Message-ID: <41393.rc196014799@nixpkgs.nixlore.dev>
In-Reply-To: <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r196014799
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -59,8 +63,10 @@ let
>      netfilterRPFilter = true;
>    } // features) kernelPatches;
>  
> -  config = import ./common-config.nix {
> -    inherit stdenv version ;
> +  # returns a config of the form

remove comment
