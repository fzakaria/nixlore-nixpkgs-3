From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: refactor U2F, docs about u2f_keys path
Date: Mon, 28 Jan 2019 18:59:57 +0000
Message-ID: <54756.rc251549194@nixpkgs.nixlore.dev>
In-Reply-To: <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
References: <54756@nixpkgs.nixlore.dev> <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54756#discussion_r251549194
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -37,12 +37,14 @@ let
> [...]
>          description = ''
>            If set, users listed in
> -          <filename>~/.config/Yubico/u2f_keys</filename> are able to log in
> -          with the associated U2F key.
> +          <filename>$XDG_CONFIG_HOME/Yubico/u2f_keys</filename> (or
> +          <filename>$HOME/.config/Yubico/u2f_keys</filename> if XDG variable is
> +          not set) are able to log in with the associated U2F key. Path can be
> +          changed using <literal>security.pam.u2f.authfile</literal> option.

Forget this one: There's `<option>foo.enable</option>` for options
