From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Fri, 11 May 2018 09:39:03 +0000
Message-ID: <39536.rc187567740@nixpkgs.nixlore.dev>
In-Reply-To: <39536.rc187558120@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev> <39536.rc187558120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#discussion_r187567740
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
> +    "CONFDIR=/run/iproute2"

Yes I think you would do this like:

```
"CONFDIR=${config.iproute2.confdir or "/run/iproute2"}"
```

& then add config as an arg.

Also add to your module implementation:

```
nixpkgs.config.iproute2.confdir = "/run/iproute2"
```
