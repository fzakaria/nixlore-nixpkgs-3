From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Installer changes
Date: Wed, 12 Jul 2017 21:50:54 +0000
Message-ID: <27342.rc127081783@nixpkgs.nixlore.dev>
In-Reply-To: <27342.patch.77ce02201e1b@nixpkgs.nixlore.dev>
References: <27342@nixpkgs.nixlore.dev> <27342.patch.77ce02201e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27342#discussion_r127081783
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -132,15 +139,17 @@ else
>      system_root=$closure
>      # Create a temporary file ending in .closure (so nixos-prepare-root knows to --import it) to transport the store closure
>      # to the filesytem we're preparing. Also delete it on exit!
> -    nix-store --export $(nix-store -qR $closure) > $system_closure
> +    # Background, so that we don't block while trying to write to the FIFO
> +    # $system_closure refers to

only a small nitpick:

```diff
- # Background, so that we don't block while trying to write to the FIFO
+ # Run in background to not block while trying to write to FIFO
  # $system_closure refers to
