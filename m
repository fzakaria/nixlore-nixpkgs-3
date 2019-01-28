From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: refactor U2F, docs about u2f_keys path
Date: Mon, 28 Jan 2019 19:02:39 +0000
Message-ID: <54756.rc251550237@nixpkgs.nixlore.dev>
In-Reply-To: <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
References: <54756@nixpkgs.nixlore.dev> <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54756#discussion_r251550237
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -527,11 +529,96 @@ in
> [...]
> +        description = ''
> +          Enables U2F PAM (<literal>pam-u2f</literal>) module.
> +
> +          If set, users listed in
> +          <filename>$XDG_CONFIG_HOME/Yubico/u2f_keys</filename> (or
> +          <filename>$HOME/.config/Yubico/u2f_keys</filename> if XDG variable is
> +          not set) are able to log in with the associated U2F key.
> +          Path can be changed using <literal>authfile</literal> option.

As per the other comments: `<literal>authfile</literal>` -> `<option>authFile</option>`
