From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: refactor U2F, docs about u2f_keys path
Date: Mon, 28 Jan 2019 09:27:04 +0000
Message-ID: <54756.rc251333417@nixpkgs.nixlore.dev>
In-Reply-To: <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
References: <54756@nixpkgs.nixlore.dev> <54756.patch.22625f896c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54756#discussion_r251333417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -527,11 +529,91 @@ in
> [...]
> +          option.
> +
> +          File format is:
> +          <literal>username:first_keyHandle,first_public_key: second_keyHandle,second_public_key</literal>
> +          This file can be generated using <command>pamu2fcfg</command> command.
> +
> +          More about that you can read on
> +          <literal>https://developers.yubico.com/pam-u2f/</literal>.

This is how to do an url in xml:
```xml
<link xlink:href="https://example.com"/>
```
There's another link in the `enable` option description too
