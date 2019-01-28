From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: refactor U2F, docs about u2f_keys path
Date: Mon, 28 Jan 2019 09:27:37 +0000
Message-ID: <54756.rc251333611@nixpkgs.nixlore.dev>
In-Reply-To: <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
References: <54756@nixpkgs.nixlore.dev> <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54756#discussion_r251333611
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -527,11 +529,91 @@ in
> [...]
> +        '';
> +      };
> +
> +      control = mkOption {
> +        default = "sufficient";
> +        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
> +        description = ''
> +          This option sets pam "control". Can be one of: required, requisite, sufficient, optional.

I think this line can be removed, this info is already covered by the type and the option name.
