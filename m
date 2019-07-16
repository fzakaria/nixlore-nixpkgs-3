From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 20:36:28 +0000
Message-ID: <64309.rc304107601@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304107601
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -18,26 +19,6 @@ in {
> [...]
> -      description = ''
> -        Your current latitude, between
> -        <literal>-90.0</literal> and <literal>90.0</literal>. Must be provided
> -        along with longitude.
> -      '';
> -    };
> -
> -    longitude = mkOption {

You need to add two `mkAliasOptionModule` so people don't get errors with this change.
