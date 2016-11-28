From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Mon, 28 Nov 2016 03:56:31 +0000
Message-ID: <11886.rc89715122@nixpkgs.nixlore.dev>
In-Reply-To: <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev> <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#discussion_r89715122
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -36,14 +36,61 @@ let
> [...]
> -        type = types.bool;
> -        description = ''
> -          If set, users listed in
> -          <filename>~/.yubico/u2f_keys</filename> are able to log in
> -          with the associated U2F key.
> -        '';
> +      u2f = {
> +        enabled = mkOption {

The attribute shoud be called `enable` like in every other module.
