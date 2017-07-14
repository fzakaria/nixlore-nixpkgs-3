From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Installer changes
Date: Fri, 14 Jul 2017 21:17:11 +0000
Message-ID: <27342.rc127550571@nixpkgs.nixlore.dev>
In-Reply-To: <27342.rc127465423@nixpkgs.nixlore.dev>
References: <27342@nixpkgs.nixlore.dev> <27342.rc127465423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27342#discussion_r127550571
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -132,7 +138,9 @@ else
>      system_root=$closure
>      # Create a temporary file ending in .closure (so nixos-prepare-root knows to --import it) to transport the store closure
>      # to the filesytem we're preparing. Also delete it on exit!

I'd say it still does, it's a FIFO rather than a regular file but I think we're still deleting it on exit?
