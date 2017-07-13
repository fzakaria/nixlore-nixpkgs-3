From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Installer changes
Date: Thu, 13 Jul 2017 05:25:52 +0000
Message-ID: <27342.rc127130794@nixpkgs.nixlore.dev>
In-Reply-To: <27342.rc127080987@nixpkgs.nixlore.dev>
References: <27342@nixpkgs.nixlore.dev> <27342.rc127080987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27342#discussion_r127130794
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -123,6 +126,10 @@ function closure() {
>  }
>  
>  system_closure="$tmpdir/system.closure"
> +# Create a FIFO — this prevents this from breaking when $tmpdir is on a small
> +# tmpfs (e.g. in image-building VMs) by essentially piping straight into
> +# nix-store --import as called in nixos-prepare-root

Yes, now that you mention it I worded that terribly.
