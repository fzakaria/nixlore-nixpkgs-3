From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Tue, 15 May 2018 10:35:46 +0000
Message-ID: <39536.rc188240219@nixpkgs.nixlore.dev>
In-Reply-To: <39536.rc187775752@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev> <39536.rc187775752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#discussion_r188240219
X-GitHub-Login: teto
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

I agree this can be cool to have as a changelogentry. How would I do that ? other PR ? what document ?
I don't see a usecase either to let the user set the path (he would lose the cache) so I am tempted to remove the `confDir = mkOption {` but the paths between the module and the package must be in sync so I would let the nixpkgs.config.iproute2.confDir. If the user can't choose confDir, then we need to agree on the default. /etc/iproute2 is the common one but I guess /run/iproute2 matches dynamic files better. I am fine either way.
