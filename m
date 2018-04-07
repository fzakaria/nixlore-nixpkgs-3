From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: introduce meta.supported
Date: Sat, 07 Apr 2018 15:45:24 +0000
Message-ID: <38544.rc179920018@nixpkgs.nixlore.dev>
In-Reply-To: <38544.patch.ae2ec904197f@nixpkgs.nixlore.dev>
References: <38544@nixpkgs.nixlore.dev> <38544.patch.ae2ec904197f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38544#discussion_r179920018
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -241,6 +241,7 @@ rec {
>                     && (if config.checkMetaRecursively or false
>                         then lib.all (d: d.meta.available or true) references
>                         else true);
> +          supported = validity.supported or false;

I think this does the wrong thing in case of unfree license.
