From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/krb5: complete rewrite
Date: Mon, 02 Oct 2017 22:28:40 +0000
Message-ID: <30014.rc142272306@nixpkgs.nixlore.dev>
In-Reply-To: <30014.rc142092219@nixpkgs.nixlore.dev>
References: <30014@nixpkgs.nixlore.dev> <30014.rc142092219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30014#discussion_r142272306
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
> @@ -0,0 +1,367 @@
> [...]
> +
> +      defaultRealm = mkOption {
> +        type = with types; nullOr str;
> +        default = null;
> +        example = "ATHENA.MIT.EDU";
> +        description = ''
> +          DEPRECATED, please use
> +          <literal>krb5.libdefaults.default_realm</literal>.

As far as I can tell, this only forwards definitions for deprecated options that have a one-to-one mapping to non-deprecated options (or just prints a warning saying what to do).  Do you think it's worth it to use `mkRenamedOptionModule` for the only deprecated option that does have a one-to-one relationship with a non-deprecated option (the one you commented on), or to go all in on `mkRenamedOptionModule` and say that those deprecated options are no longer supported at all?
