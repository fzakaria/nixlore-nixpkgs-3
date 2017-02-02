From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asterisk: add lts version
Date: Thu, 02 Feb 2017 12:46:16 +0000
Message-ID: <22358.rc99111918@nixpkgs.nixlore.dev>
In-Reply-To: <22358.patch.59fd1c802ea1@nixpkgs.nixlore.dev>
References: <22358@nixpkgs.nixlore.dev> <22358.patch.59fd1c802ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22358#discussion_r99111918
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
> @@ -1,59 +1,51 @@
> -{ stdenv, pkgs, fetchurl, fetchgit,
> +let versions = {
> +  stable = ./stable.nix;
> +  lts = ./lts.nix;
> +};
> +in
> +{ stdenv, pkgs,

I think this is unusual style. The only differences between the two versions (lts & stable) are version and hash. So it would be smarter to switch inside one nix-file, compare for example PostgreSQL https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/default.nix
