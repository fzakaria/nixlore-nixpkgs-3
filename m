From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Mon, 07 Oct 2019 22:20:24 +0000
Message-ID: <68135.rc332262942@nixpkgs.nixlore.dev>
In-Reply-To: <68135.patch.88f65fca79f8@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev> <68135.patch.88f65fca79f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#discussion_r332262942
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -2,27 +2,32 @@
> [...]
>  buildGoModule rec {
>    pname = "conftest";
> -  version = "0.12.0";
> +  version = "0.14.0";
> +
> +  // Something subtle in the go sum db is causing every download to
> +  // get a new sum (and thus breaking the hash). This disables the
> +  // fetching of the sum from the go sum database.

This seems to be breaking the build; I assume these are meant to be comments :P
