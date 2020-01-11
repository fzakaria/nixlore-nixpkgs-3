From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davfs2: substitute ps command
Date: Sat, 11 Jan 2020 21:09:41 +0000
Message-ID: <77527.rc365542260@nixpkgs.nixlore.dev>
In-Reply-To: <77527.patch.3c91bfdef7d6@nixpkgs.nixlore.dev>
References: <77527@nixpkgs.nixlore.dev> <77527.patch.3c91bfdef7d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77527#discussion_r365542260
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/davfs2/default.nix b/pkgs/tools/filesystems/davfs2/default.nix
> @@ -10,11 +16,21 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
>  
>    configureFlags = [ "--sysconfdir=/etc" ];
>  
> -  makeFlags = ["sbindir=$(out)/sbin" "ssbindir=$(out)/sbin"];
> +  makeFlags = [
> +    "sbindir=$(out)/sbin"
> +    "ssbindir=$(out)/sbin"

is `$(out)` or `${placeholder "out"}` preferred?
