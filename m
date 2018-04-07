From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: introduce meta.supported
Date: Sat, 07 Apr 2018 19:48:05 +0000
Message-ID: <38544.rc179926241@nixpkgs.nixlore.dev>
In-Reply-To: <38544.rc179920018@nixpkgs.nixlore.dev>
References: <38544@nixpkgs.nixlore.dev> <38544.rc179920018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38544#discussion_r179926241
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -241,6 +241,7 @@ rec {
>                     && (if config.checkMetaRecursively or false
>                         then lib.all (d: d.meta.available or true) references
>                         else true);
> +          supported = validity.supported or false;

Good point, should allowUnfree influence the enable condition or not?
