From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Installer changes
Date: Wed, 12 Jul 2017 21:47:08 +0000
Message-ID: <27342.rc127080987@nixpkgs.nixlore.dev>
In-Reply-To: <27342.patch.77ce02201e1b@nixpkgs.nixlore.dev>
References: <27342@nixpkgs.nixlore.dev> <27342.patch.77ce02201e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27342#discussion_r127080987
X-GitHub-Login: Mic92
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

`this prevents this` sounds strange. 

From the perspective of a future reader the following might be easier to read:

```
# Pipes `nix-store --export` into `nix-store --import` using a FIFO to save disk io/temporary disk space.
# `nix-store --import` will be called from nixos-prepare-root.
```
