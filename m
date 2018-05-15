From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Tue, 15 May 2018 10:00:41 +0000
Message-ID: <39536.rc188231316@nixpkgs.nixlore.dev>
In-Reply-To: <39536.rc187775752@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev> <39536.rc187775752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#discussion_r188231316
X-GitHub-Login: andir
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

IMHO this requires a change log entry.

I am also not so sure if changing the default to `/run` is a good decision. If someone needs this the configuration will be set to whatever the user wants and the default behavior should not be altered if not used.

Am I missing something?
