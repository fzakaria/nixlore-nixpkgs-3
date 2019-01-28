From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: refactor U2F, docs about u2f_keys path
Date: Mon, 28 Jan 2019 09:26:06 +0000
Message-ID: <54756.rc251333091@nixpkgs.nixlore.dev>
In-Reply-To: <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
References: <54756@nixpkgs.nixlore.dev> <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54756#discussion_r251333091
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -527,11 +529,91 @@ in
> [...]
> +          More about that you can read on
> +          <literal>https://developers.yubico.com/pam-u2f/</literal>.
> +        '';
> +      };
> +
> +      authfile = mkOption {
> +        default = "";
> +        type = types.str;

I suggest `types.str -> types.nullOr types.path`
