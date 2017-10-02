From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/krb5: complete rewrite
Date: Mon, 02 Oct 2017 09:28:08 +0000
Message-ID: <30014.rc142092219@nixpkgs.nixlore.dev>
In-Reply-To: <30014.patch.1406e249b302@nixpkgs.nixlore.dev>
References: <30014@nixpkgs.nixlore.dev> <30014.patch.1406e249b302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30014#discussion_r142092219
X-GitHub-Login: Mic92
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

Are you aware of `nixos/modules/rename.nix`?
