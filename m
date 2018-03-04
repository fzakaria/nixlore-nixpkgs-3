From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: make package configurable
Date: Sun, 04 Mar 2018 13:17:20 +0000
Message-ID: <36265.rc172048465@nixpkgs.nixlore.dev>
In-Reply-To: <36265.patch.d8f8253d3f04@nixpkgs.nixlore.dev>
References: <36265@nixpkgs.nixlore.dev> <36265.patch.d8f8253d3f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36265#discussion_r172048465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
> @@ -1,5 +1,6 @@
> -{ stdenv, fetchurl, fetchpatch }:
> +{ lib, stdenv, fetchurl, fetchpatch, writeText, config ? null }:

Mhm, `conf` is a pretty generic term that might be set accidentially in `all-packages.nix`

Adding
```
riot-web = callPackage ../applications/networking/instant-messengers/riot/riot-web.nix {
  conf = config.riot-web.conf or null;
};
```

to `all-packages.nix` helps to avoid namespace pollution.
It can be still overridden with the `override` function, but it can be also set in:
`~/.config/nixpkgs/config.nix` via `riot-web.conf`
I think renaming it from `conf` to `config` also don't hurt.
