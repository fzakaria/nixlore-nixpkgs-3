From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Sat, 12 May 2018 15:36:39 +0000
Message-ID: <39536.rc187775752@nixpkgs.nixlore.dev>
In-Reply-To: <39536.patch.1e0975f4c059@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev> <39536.patch.1e0975f4c059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#discussion_r187775752
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
> @@ -26,8 +26,9 @@ stdenv.mkDerivation rec {
>      "HDRDIR=$(TMPDIR)/include/iproute2" # Don't install headers
>    ];
>  
> +  # enable iproute2 module if you want this folder to be created
>    buildFlags = [
> -    "CONFDIR=/etc/iproute2"
> +    "CONFDIR=${config.networking.iproute2.confDir or "/run/iproute2"}"

Can you verify if this works? That is can you change confDir and get a different value passed to buildFlags? I'm not 100% on this but I think you need to directly pass it with ```nixpkgs.config``` in your module (see https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/misc/nixpkgs.nix#L92-L106). Nixpkgs & NixOS have different config sets which can be confusing.
