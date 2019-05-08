From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 08 May 2019 18:42:36 +0000
Message-ID: <60943.rc282197829@nixpkgs.nixlore.dev>
In-Reply-To: <60943.rc282079140@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev> <60943.rc282079140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#discussion_r282197829
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -63,20 +54,17 @@ stdenv.mkDerivation {
> [...]
> -
> -    # Build kernel modules
> -    export INSTALL_MOD_PATH=$out
> +  configurePhase = "true";
>  
> +  buildPhase = ''
> +    # Build kernel modules.
> +    cd src

`src` has just the kernel modules source code, sibling directories have other stuff including prebuilt binaries. See how a few lines later (`cd ../..`) we are right back in the same directory.
