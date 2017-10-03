From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/krb5: complete rewrite
Date: Tue, 03 Oct 2017 08:48:40 +0000
Message-ID: <30014.rc142344725@nixpkgs.nixlore.dev>
In-Reply-To: <30014.rc142092219@nixpkgs.nixlore.dev>
References: <30014@nixpkgs.nixlore.dev> <30014.rc142092219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30014#discussion_r142344725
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

That's how I feel about it too, but not strongly - I would be happy to change it if that is the preferred way of doing things!
