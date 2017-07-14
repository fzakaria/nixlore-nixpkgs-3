From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Installer changes
Date: Fri, 14 Jul 2017 21:16:30 +0000
Message-ID: <27342.rc127550478@nixpkgs.nixlore.dev>
In-Reply-To: <27342.rc127461439@nixpkgs.nixlore.dev>
References: <27342@nixpkgs.nixlore.dev> <27342.rc127461439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27342#discussion_r127550478
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -132,7 +138,9 @@ else
>      system_root=$closure
>      # Create a temporary file ending in .closure (so nixos-prepare-root knows to --import it) to transport the store closure
>      # to the filesytem we're preparing. Also delete it on exit!
> -    nix-store --export $(nix-store -qR $closure) > $system_closure
> +    # Run in background to avoid blocking while trying to write to the FIFO
> +    # $system_closure refers to
> +    nix-store --export $(nix-store -qR $closure) > $system_closure &

We already have concurrency of the same form going on (just expressed with a different syntax) everywhere that pipes are used ;) but yes, if `nix copy` allows doing this without any of that I absolutely agree that it's a better idea.
