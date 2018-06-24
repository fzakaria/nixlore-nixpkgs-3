From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Sun, 24 Jun 2018 15:44:12 +0000
Message-ID: <41393.rc197644019@nixpkgs.nixlore.dev>
In-Reply-To: <41393.rc197624330@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.rc197624330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r197644019
X-GitHub-Login: teto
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

when reworking the original PR, the features system had changed a bit and I came up with the hack to remove later. I had forgotten about it; I pushed a 3rd commit which uses features.xdom0 instead. It should fix it.
