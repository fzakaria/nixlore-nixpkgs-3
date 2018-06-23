From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Sat, 23 Jun 2018 22:51:01 +0000
Message-ID: <41393.rc197624330@nixpkgs.nixlore.dev>
In-Reply-To: <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r197624330
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1,726 +1,690 @@
> [...]
> -  ''}
> -
> -  ${extraConfig}
> -''
> +with import ../../../../lib/kernel.nix { inherit (stdenv) lib; inherit version; };
> +
> +let
> +  # temporary hack

Hmm, what's this for?
