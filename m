From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: add more dictionaries and some documentation
Date: Sat, 10 Feb 2018 14:16:40 +0000
Message-ID: <34798.rc167400126@nixpkgs.nixlore.dev>
In-Reply-To: <34798.patch.3f9ada02ae73@nixpkgs.nixlore.dev>
References: <34798@nixpkgs.nixlore.dev> <34798.patch.3f9ada02ae73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34798#discussion_r167400126
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -1,137 +1,217 @@
> -{stdenv, fetchurl, aspell, which}:
> +{lib, stdenv, fetchurl, aspell, which}:
> +
> +with lib;
> +
> +/* HOWTO:

This only considers the method where dicts are installed separate from aspell, and not `aspellWithDicts`. Perhaps there is a better place for this comment? Otherwise, it's good to have the explanation!
