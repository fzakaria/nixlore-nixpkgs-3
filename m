From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: refactor U2F, docs about u2f_keys path
Date: Mon, 28 Jan 2019 09:28:12 +0000
Message-ID: <54756.rc251333871@nixpkgs.nixlore.dev>
In-Reply-To: <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
References: <54756@nixpkgs.nixlore.dev> <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54756#discussion_r251333871
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -527,11 +529,91 @@ in
> [...]
> +        default = "sufficient";
> +        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
> +        description = ''
> +          This option sets pam "control". Can be one of: required, requisite, sufficient, optional.
> +          If you want to have multi factor authentication, use "required".
> +          If you want to use U2F device instead of regular password, use "sufficient".
> +
> +          Read <literal>man pam.conf</literal> for better understanding of this option.

This is how to do a man page entry in xml (it's a bit painful..):
```xml
<citerefentry><refentrytitle>man</refentrytitle><manvolnum>1</manvolnum></citerefentry>
```
