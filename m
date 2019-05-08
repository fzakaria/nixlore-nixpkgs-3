From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 08 May 2019 13:59:07 +0000
Message-ID: <60943.rc282079140@nixpkgs.nixlore.dev>
In-Reply-To: <60943.patch.5bec9dc65b46@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev> <60943.patch.5bec9dc65b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#discussion_r282079140
X-GitHub-Login: flokli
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

if we clean in `unpackPhase`, and there's only `src` left, we should automatically enter it if I'm not mistaken.
