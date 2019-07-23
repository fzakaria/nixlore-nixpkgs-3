From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: 2.1.1 -> 2.2.0
Date: Tue, 23 Jul 2019 08:59:11 +0000
Message-ID: <65293.rc306205338@nixpkgs.nixlore.dev>
In-Reply-To: <65293.rc306203062@nixpkgs.nixlore.dev>
References: <65293@nixpkgs.nixlore.dev> <65293.rc306203062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65293#discussion_r306205338
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -1,26 +1,20 @@
> [...]
>    avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
>  }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {
>    name = "barrier-${version}";
> -  version = "2.1.1";
> +  version = "2.2.0";

Perhaps it we support `macOS 10.12` (can't remember).

But I'd go with your intuition first since you actually use this.
