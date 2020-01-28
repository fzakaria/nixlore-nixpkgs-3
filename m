From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dovecot: add an option to enable mail_plugins
Date: Tue, 28 Jan 2020 19:12:43 +0000
Message-ID: <76739.rc372001582@nixpkgs.nixlore.dev>
In-Reply-To: <76739.patch.7a40ced06b02@nixpkgs.nixlore.dev>
References: <76739@nixpkgs.nixlore.dev> <76739.patch.7a40ced06b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76739#discussion_r372001582
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -183,6 +186,40 @@ in
> [...]
> +      };
> +    in
> +    mkOption {
> +      type = with types; submodule {
> +        options = {
> +          globally = mkOption {
> +            type = plugins "top-level";
> +            example = { enable =[ "virtual" ]; };

```suggestion
            example = { enable = [ "virtual" ]; };
```
